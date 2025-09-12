import 'package:flutter/material.dart';
import '../../../core/app_export.dart';
import '../../../data/apiClient/api_client.dart';
import '../models/chat_message_model.dart';

class ChatDetailController extends GetxController {
  final ApiClient _apiClient = Get.find<ApiClient>();
  
  RxList<ChatMessageModel> messages = <ChatMessageModel>[].obs;
  RxBool isLoading = false.obs;
  RxString errorMessage = ''.obs;
  
  // Chat info
  RxString chatId = ''.obs;
  RxString otherUserId = ''.obs;
  RxString otherUserName = ''.obs;
  RxString otherUserAvatar = ''.obs;
  
  // Message input
  TextEditingController messageController = TextEditingController();
  RxBool isSending = false.obs;

  @override
  void onInit() {
    super.onInit();
    _loadChatInfo();
    _loadMessages();
  }

  void _loadChatInfo() {
    // Get chat info from route arguments
    final arguments = Get.arguments as Map<String, dynamic>? ?? {};
    chatId.value = arguments['chatId'] ?? '';
    otherUserId.value = arguments['otherUserId'] ?? '';
    otherUserName.value = arguments['otherUserName'] ?? 'Unknown User';
    otherUserAvatar.value = arguments['avatarUrl'] ?? ImageConstant.imgEllipse24;
    
    print('💬 [ChatDetail] Loaded chat info: ${otherUserName.value} (${chatId.value})');
  }

  Future<void> _loadMessages() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      
      final currentChatId = chatId.value;
      if (currentChatId.isEmpty) {
        print('❌ [ChatDetail] No chat ID available');
        errorMessage.value = 'Чат не найден';
        return;
      }
      
      print('🔍 [ChatDetail] Loading messages for chat: $currentChatId');
      
      final result = await _apiClient.getChatMessages(currentChatId);
      
      if (result['success'] == true) {
        final messagesData = result['data'] as List? ?? [];
        print('✅ [ChatDetail] Loaded ${messagesData.length} messages');
        
        // Get current user ID for determining isMe
        final currentUserId = _apiClient.getUserId() ?? '';
        
        messages.value = messagesData.map((messageData) {
          final senderId = messageData['senderId']?.toString() ?? '';
          final isMe = senderId == currentUserId;
          
          return ChatMessageModel.example(
            id: messageData['id']?.toString() ?? '',
            content: messageData['content']?.toString() ?? '',
            senderId: senderId,
            senderName: isMe ? 'Вы' : otherUserName.value,
            isMe: isMe,
            timestamp: messageData['createdAt'] != null 
                ? DateTime.parse(messageData['createdAt']) 
                : DateTime.now(),
          );
        }).toList();
        
        print('✅ [ChatDetail] Processed ${messages.length} messages');
      } else {
        print('❌ [ChatDetail] Failed to load messages: ${result['error']}');
        errorMessage.value = result['error'] ?? 'Не удалось загрузить сообщения';
        messages.value = [];
      }
    } catch (e) {
      print('❌ [ChatDetail] Exception loading messages: $e');
      errorMessage.value = 'Ошибка загрузки сообщений';
      messages.value = [];
    } finally {
      isLoading.value = false;
    }
  }

  void sendMessage() async {
    final messageText = messageController.text.trim();
    if (messageText.isEmpty) return;
    
    isSending.value = true;
    
    try {
      print('💬 [ChatDetail] Sending message: $messageText to chat: ${chatId.value}');
      
      // Call the real API
      final result = await _apiClient.sendMessage(chatId.value, messageText);
      
      if (result['success'] == true) {
        final messageData = result['data'];
        
        // Create message model from API response
        final newMessage = ChatMessageModel.example(
          id: messageData['id'] ?? DateTime.now().millisecondsSinceEpoch.toString(),
          content: messageData['content'] ?? messageText,
          senderId: messageData['senderId'] ?? 'user123',
          senderName: 'Вы',
          isMe: true,
          timestamp: messageData['createdAt'] != null 
              ? DateTime.parse(messageData['createdAt']) 
              : DateTime.now(),
        );
        
        // Clear input first
        messageController.clear();
        
        // Refresh messages to get the latest state from server
        await _loadMessages();
        
        print('✅ [ChatDetail] Message sent successfully: ${messageData['id']}');
      } else {
        print('❌ [ChatDetail] Failed to send message: ${result['error']}');
        Get.snackbar(
          'Ошибка',
          result['error'] ?? 'Не удалось отправить сообщение',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      print('❌ [ChatDetail] Exception sending message: $e');
      Get.snackbar(
        'Ошибка',
        'Произошла ошибка при отправке сообщения',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isSending.value = false;
    }
  }

  void onBackPressed() {
    Get.back();
  }

  Future<void> refreshMessages() async {
    await _loadMessages();
  }

  @override
  void onClose() {
    messageController.dispose();
    super.onClose();
  }
}