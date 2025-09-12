import 'package:get/get.dart';
import '../../../core/app_export.dart';

class MessageItemModel {
  Rx<String>? chatId;
  Rx<String>? avatar;
  Rx<String>? name;
  Rx<String>? lastMessage;
  Rx<String>? time;
  Rx<bool>? hasNotification;
  Rx<bool>? isPhotoMessage;
  Rx<String>? userId;
  Rx<int>? unreadCount;

  MessageItemModel({
    this.chatId,
    this.avatar,
    this.name,
    this.lastMessage,
    this.time,
    this.hasNotification,
    this.isPhotoMessage,
    this.userId,
    this.unreadCount,
  });

  // Factory constructor to create from API response
  factory MessageItemModel.fromApi(Map<String, dynamic> chat, String currentUserId) {
    print('🔍 [MessageItemModel] Processing chat: ${chat['id']}');
    print('🔍 [MessageItemModel] Raw chat data: $chat');
    print('🔍 [MessageItemModel] Current user: $currentUserId');
    print('🔍 [MessageItemModel] UserA: ${chat['userAId']}, UserB: ${chat['userBId']}');
    
    // Determine which user is the "other" user in the chat
    final userA = chat['userA'];
    final userB = chat['userB'];
    final userAId = chat['userAId']?.toString() ?? '';
    final userBId = chat['userBId']?.toString() ?? '';
    
    // Find the other user (not the current user)
    Map<String, dynamic>? otherUser;
    print('🔍 [MessageItemModel] UserA data: $userA');
    print('🔍 [MessageItemModel] UserB data: $userB');
    
    if (userAId == currentUserId) {
      otherUser = userB;
      print('🔍 [MessageItemModel] Current user is userA, using userB as other');
    } else if (userBId == currentUserId) {
      otherUser = userA;
      print('🔍 [MessageItemModel] Current user is userB, using userA as other');
    } else {
      // If current user ID doesn't match either, default to userB
      otherUser = userB ?? userA;
      print('🔍 [MessageItemModel] Current user not found in chat, defaulting to ${otherUser != null ? 'userB' : 'userA'}');
    }
    
    print('🔍 [MessageItemModel] Other user: ${otherUser?['fullName']}');
    
    // Get the latest message if available
    final messages = chat['messages'] as List? ?? [];
    final latestMessage = messages.isNotEmpty ? messages.last : null;
    
    print('🔍 [MessageItemModel] Latest message: ${latestMessage?['content']}');
    
    final otherUserAvatar = otherUser?['avatarUrl']?.toString() ?? ImageConstant.imgMask;
    final otherUserName = otherUser?['fullName']?.toString() ?? 'Unknown User';
    final otherUserId = otherUser?['id']?.toString() ?? '';
    final messageContent = latestMessage?['content']?.toString() ?? 'No messages yet';
    final formattedTime = _formatTime(latestMessage?['createdAt']);
    final unreadCount = chat['unreadCount'] ?? 0;
    final hasUnread = unreadCount > 0;
    
    return MessageItemModel(
      chatId: Rx<String>((chat['id'] ?? '').toString()),
      avatar: Rx<String>(otherUserAvatar),
      name: Rx<String>(otherUserName),
      lastMessage: Rx<String>(messageContent),
      time: Rx<String>(formattedTime),
      hasNotification: Rx<bool>(hasUnread),
      isPhotoMessage: Rx<bool>(false),
      userId: Rx<String>(otherUserId),
      unreadCount: Rx<int>(unreadCount),
    );
  }
  
  static String _formatTime(String? createdAt) {
    if (createdAt == null) return '';
    
    try {
      final messageTime = DateTime.parse(createdAt);
      final now = DateTime.now();
      final difference = now.difference(messageTime);
      
      if (difference.inDays == 0) {
        // Today - show time
        return '${messageTime.hour.toString().padLeft(2, '0')}:${messageTime.minute.toString().padLeft(2, '0')}';
      } else if (difference.inDays == 1) {
        return 'вчера';
      } else if (difference.inDays < 7) {
        final weekdays = ['пн', 'вт', 'ср', 'чт', 'пт', 'сб', 'вс'];
        return weekdays[messageTime.weekday - 1];
      } else {
        return '${messageTime.day}.${messageTime.month.toString().padLeft(2, '0')}.${messageTime.year}';
      }
    } catch (e) {
      return '';
    }
  }
}
