import 'package:get/get.dart';

class ChatMessageModel {
  Rx<String>? id;
  Rx<String>? content;
  Rx<String>? senderId;
  Rx<String>? senderName;
  Rx<DateTime>? timestamp;
  Rx<bool>? isMe;
  Rx<String>? messageType; // text, image, etc.

  ChatMessageModel({
    this.id,
    this.content,
    this.senderId,
    this.senderName,
    this.timestamp,
    this.isMe,
    this.messageType,
  });

  // Factory constructor for hardcoded messages
  factory ChatMessageModel.example({
    required String id,
    required String content,
    required String senderId,
    required String senderName,
    required bool isMe,
    DateTime? timestamp,
    String messageType = 'text',
  }) {
    return ChatMessageModel(
      id: id.obs,
      content: content.obs,
      senderId: senderId.obs,
      senderName: senderName.obs,
      timestamp: (timestamp ?? DateTime.now()).obs,
      isMe: isMe.obs,
      messageType: messageType.obs,
    );
  }

  String get formattedTime {
    final time = timestamp?.value ?? DateTime.now();
    return '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
  }
}