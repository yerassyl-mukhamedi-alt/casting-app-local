import 'package:flutter/material.dart';
import '../../core/app_export.dart';
import '../../widgets/custom_image_view.dart';
import './controller/chat_detail_controller.dart';
import './widgets/message_bubble_widget.dart';

class ChatDetailScreen extends StatelessWidget {
  ChatDetailScreen({Key? key}) : super(key: key);

  final ChatDetailController controller = Get.put(ChatDetailController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appTheme.blackCustom,
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(ImageConstant.imgGroupGray90007891x391),
            fit: BoxFit.cover,
          
            opacity: 0.3,
          ),
        ),
        child: Column(
          children: [
            _buildAppBar(),
            Expanded(child: _buildMessagesList()),
            _buildMessageInput(),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar() {
    return Container(
      padding: EdgeInsets.only(
        top: 50.h,
        left: 16.h,
        right: 16.h,
        bottom: 16.h,
      ),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.4),
        border: Border(
          bottom: BorderSide(
            color: appTheme.gray300.withOpacity(0.3),
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: controller.onBackPressed,
            child: Container(
              padding: EdgeInsets.all(8.h),
              child: Icon(
                Icons.arrow_back_ios,
                color: Colors.white,
                size: 20.h,
              ),
            ),
          ),
          SizedBox(width: 8.h),
          Obx(() => Container(
            width: 40.h,
            height: 40.h,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: appTheme.gray300, width: 1),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20.h),
              child: CustomImageView(
                imagePath: controller.otherUserAvatar.value,
                width: 40.h,
                height: 40.h,
                fit: BoxFit.cover,
              ),
            ),
          )),
          SizedBox(width: 12.h),
          Expanded(
            child: Obx(() => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  controller.otherUserName.value,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18.fSize,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  'в сети',
                  style: TextStyle(
                    color: appTheme.greenCustom,
                    fontSize: 12.fSize,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            )),
          ),
          GestureDetector(
            onTap: () {
              // TODO: Add more options (call, video, etc.)
              print('More options tapped');
            },
            child: Container(
              padding: EdgeInsets.all(8.h),
              child: Icon(
                Icons.more_vert,
                color: Colors.white,
                size: 24.h,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMessagesList() {
    return Obx(() {
      if (controller.isLoading.value) {
        return Center(
          child: CircularProgressIndicator(
            color: appTheme.colorFFF78D,
          ),
        );
      }

      if (controller.messages.isEmpty) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.chat_bubble_outline,
                size: 64.h,
                color: appTheme.gray500,
              ),
              SizedBox(height: 16.h),
              Text(
                'Начните разговор',
                style: TextStyle(
                  color: appTheme.gray500,
                  fontSize: 16.fSize,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        );
      }

      return ListView.builder(
        padding: EdgeInsets.symmetric(vertical: 8.h),
        itemCount: controller.messages.length,
        itemBuilder: (context, index) {
          return MessageBubbleWidget(
            message: controller.messages[index],
          );
        },
      );
    });
  }

  Widget _buildMessageInput() {
    return Container(
      padding: EdgeInsets.all(16.h),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.4),
        border: Border(
          top: BorderSide(
            color: appTheme.gray300.withOpacity(0.3),
            width: 1,
          ),
        ),
      ),
      child: SafeArea(
        child: Row(
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: appTheme.gray800,
                  borderRadius: BorderRadius.circular(24.h),
                  border: Border.all(
                    color: appTheme.gray600,
                    width: 1,
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: controller.messageController,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16.fSize,
                        ),
                        decoration: InputDecoration(
                          hintText: 'Введите сообщение...',
                          hintStyle: TextStyle(
                            color: appTheme.gray400,
                            fontSize: 16.fSize,
                          ),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 16.h,
                            vertical: 12.h,
                          ),
                        ),
                        maxLines: null,
                        textInputAction: TextInputAction.newline,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        // TODO: Add attachment functionality
                        print('Attachment tapped');
                      },
                      child: Container(
                        padding: EdgeInsets.all(8.h),
                        child: Icon(
                          Icons.attach_file,
                          color: appTheme.gray400,
                          size: 20.h,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(width: 8.h),
            Obx(() => GestureDetector(
              onTap: controller.isSending.value ? null : controller.sendMessage,
              child: Container(
                width: 48.h,
                height: 48.h,
                decoration: BoxDecoration(
                  color: controller.isSending.value 
                      ? appTheme.gray600 
                      : appTheme.colorFFF78D,
                  shape: BoxShape.circle,
                ),
                child: controller.isSending.value
                    ? SizedBox(
                        width: 20.h,
                        height: 20.h,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : Icon(
                        Icons.send,
                        color: Colors.white,
                        size: 20.h,
                      ),
              ),
            )),
          ],
        ),
      ),
    );
  }
}