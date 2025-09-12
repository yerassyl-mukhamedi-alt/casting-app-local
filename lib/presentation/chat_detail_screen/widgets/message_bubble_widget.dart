import 'package:flutter/material.dart';
import '../../../core/app_export.dart';
import '../models/chat_message_model.dart';

class MessageBubbleWidget extends StatelessWidget {
  final ChatMessageModel message;

  const MessageBubbleWidget({
    Key? key,
    required this.message,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isMe = message.isMe?.value ?? false;
    
    return Container(
      margin: EdgeInsets.symmetric(vertical: 4.h, horizontal: 16.h),
      child: Row(
        mainAxisAlignment: isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!isMe) _buildAvatar(),
          if (!isMe) SizedBox(width: 8.h),
          Flexible(
            child: Container(
              constraints: BoxConstraints(maxWidth: 280.h),
              padding: EdgeInsets.symmetric(horizontal: 16.h, vertical: 12.h),
              decoration: BoxDecoration(
                color: isMe ? appTheme.colorFFF78D : appTheme.gray200,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(16.h),
                  topRight: Radius.circular(16.h),
                  bottomLeft: isMe ? Radius.circular(16.h) : Radius.circular(4.h),
                  bottomRight: isMe ? Radius.circular(4.h) : Radius.circular(16.h),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    message.content?.value ?? '',
                    style: TextStyle(
                      color: isMe ? Colors.white : Colors.black87,
                      fontSize: 16.fSize,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    message.formattedTime,
                    style: TextStyle(
                      color: isMe ? Colors.white70 : Colors.black54,
                      fontSize: 12.fSize,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (isMe) SizedBox(width: 8.h),
          if (isMe) _buildMyAvatar(),
        ],
      ),
    );
  }

  Widget _buildAvatar() {
    return Container(
      width: 32.h,
      height: 32.h,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: appTheme.gray300, width: 1),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16.h),
        child: Image.asset(
          ImageConstant.imgMask,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              color: appTheme.gray300,
              child: Icon(
                Icons.person,
                color: appTheme.gray600,
                size: 20.h,
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildMyAvatar() {
    return Container(
      width: 32.h,
      height: 32.h,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: appTheme.colorFFF78D,
        border: Border.all(color: appTheme.colorFFE5E7, width: 1),
      ),
      child: Icon(
        Icons.person,
        color: Colors.white,
        size: 20.h,
      ),
    );
  }
}