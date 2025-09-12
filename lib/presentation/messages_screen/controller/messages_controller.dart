import 'package:flutter/material.dart';
import '../../../core/app_export.dart';
import '../../../data/apiClient/api_client.dart';
import '../models/message_item_model.dart';

class MessagesController extends GetxController {
  final ApiClient _apiClient = Get.find<ApiClient>();
  
  RxList<MessageItemModel> messages = <MessageItemModel>[].obs;
  RxBool isLoading = false.obs;
  RxString errorMessage = ''.obs;
  
  // Current user ID - get from API client storage
  String currentUserId = '';

  @override
  void onInit() {
    super.onInit();
    // Get current user ID from storage
    currentUserId = _apiClient.getUserId() ?? '';
    print('🔍 [Messages] Current user ID: $currentUserId');
    fetchChats();
  }

  Future<void> fetchChats() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      
      print('🔍 [Messages] Fetching chats...');
      
      final result = await _apiClient.getMyChats();
      print('📊 [Messages] Full API result: $result');
      
      if (result['success'] == true) {
        final chatsData = result['data'] as List? ?? [];
        print('✅ [Messages] Raw chats data: $chatsData');
        print('✅ [Messages] Loaded ${chatsData.length} chats');
        
        messages.value = chatsData.map((chat) {
          return MessageItemModel.fromApi(chat, currentUserId);
        }).toList();
        
        // Sort by most recent activity
        messages.sort((a, b) {
          final timeA = a.time?.value ?? '';
          final timeB = b.time?.value ?? '';
          return timeB.compareTo(timeA);
        });
        
      } else {
        print('❌ [Messages] Failed to load chats: ${result['error']}');
        errorMessage.value = result['error'] ?? 'Failed to load chats';
        messages.value = [];
      }
    } catch (e) {
      print('❌ [Messages] Exception loading chats: $e');
      errorMessage.value = 'Error loading chats: ${e.toString()}';
      messages.value = [];
    } finally {
      isLoading.value = false;
    }
  }

  void onMessageTap(MessageItemModel messageModel) {
    final chatId = messageModel.chatId?.value ?? '';
    if (chatId.isNotEmpty) {
      // Navigate to chat detail screen
      Get.toNamed(
        '/chat_detail_screen',
        arguments: {
          'chatId': chatId,
          'otherUserId': messageModel.userId?.value ?? '',
          'otherUserName': messageModel.name?.value ?? '',
          'avatarUrl': messageModel.avatar?.value ?? '',
        },
      );
      print('Opening chat: $chatId with ${messageModel.name?.value}');
    } else {
      print('Error: No chat ID available');
    }
  }

  Future<void> refreshChats() async {
    await fetchChats();
  }
  
  // Method to start a new chat (called from service detail screen)
  Future<String?> startChatWithUser(String targetUserId) async {
    try {
      print('🔄 [Messages] Starting chat with user: $targetUserId');
      
      final result = await _apiClient.startChat(targetUserId);
      
      if (result['success'] == true) {
        final chatData = result['data'];
        final chatId = chatData['id'];
        
        print('✅ [Messages] Chat started/found: $chatId');
        
        // Refresh the chats list to include the new chat
        await fetchChats();
        
        return chatId;
      } else {
        print('❌ [Messages] Failed to start chat: ${result['error']}');
        Get.snackbar(
          'Ошибка',
          result['error'] ?? 'Не удалось начать чат',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        return null;
      }
    } catch (e) {
      print('❌ [Messages] Exception starting chat: $e');
      Get.snackbar(
        'Ошибка',
        'Произошла ошибка при создании чата',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return null;
    }
  }
}
