import 'package:flutter/material.dart';

import '../../core/app_export.dart';
import '../../core/localization/localization_service.dart';
import '../../widgets/custom_image_view.dart';
import './controller/messages_controller.dart';
import './models/message_item_model.dart';
import './widgets/message_item_widget.dart';

// Modified: Fixed import path

class MessagesScreenInitialPage extends StatelessWidget {
  MessagesScreenInitialPage({Key? key}) : super(key: key);

  MessagesController controller = Get.put(MessagesController());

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
        child: Container(
          height: 698.h,
          width: 393.h,
          padding: EdgeInsets.only(top: 52.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildLogoSection(),
              _buildHeaderSection(),
              _buildMessagesList(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLogoSection() {
    return Container(
      margin: EdgeInsets.only(left: 21.h),
      child: CustomImageView(
        imagePath: ImageConstant.img162x150,
        height: 62.h,
        width: 150.h,
      ),
    );
  }

  Widget _buildHeaderSection() {
    return Container(
      margin: EdgeInsets.only(left: 12.h, top: 27.h),
      child: Obx(() => Text(
        tr('messages'),
        style: TextStyleHelper.instance.headline24SemiBoldMontserratAlternates
            .copyWith(height: 1.25),
      )),
    );
  }

  Widget _buildMessagesList() {
    return Expanded(
      child: Container(
        margin: EdgeInsets.only(left: 18.h, top: 13.h, right: 18.h),
        height: 417.h,
        child: Obx(() {
          if (controller.isLoading.value) {
            return Center(
              child: CircularProgressIndicator(
                color: appTheme.colorFFF78D,
              ),
            );
          }
          
          if (controller.errorMessage.value.isNotEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.error_outline,
                    size: 48.h,
                    color: appTheme.redCustom,
                  ),
                  SizedBox(height: 16.h),
                  Obx(() => Text(
                    tr('error'),
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18.fSize,
                      fontWeight: FontWeight.w600,
                    ),
                  )),
                  SizedBox(height: 8.h),
                  Text(
                    controller.errorMessage.value,
                    style: TextStyle(
                      color: appTheme.colorFF8080,
                      fontSize: 14.fSize,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 16.h),
                  ElevatedButton(
                    onPressed: controller.refreshChats,
                    child: Text('Повторить'),
                  ),
                ],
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
                    color: appTheme.colorFF8080,
                  ),
                  SizedBox(height: 16.h),
                  Obx(() => Text(
                    tr('no_messages'),
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18.fSize,
                      fontWeight: FontWeight.w600,
                    ),
                  )),
                  SizedBox(height: 8.h),
                  Obx(() => Text(
                    tr('your_chats_appear_here'),
                    style: TextStyle(
                      color: appTheme.colorFF8080,
                      fontSize: 14.fSize,
                    ),
                  )),
                ],
              ),
            );
          }
          
          return ListView.separated(
            itemCount: controller.messages.length,
            separatorBuilder: (context, index) => SizedBox(height: 17.h),
            itemBuilder: (context, index) {
              MessageItemModel messageModel = controller.messages[index];
              return MessageItemWidget(
                messageModel: messageModel,
                onTap: () => controller.onMessageTap(messageModel),
              );
            },
          );
        }),
      ),
    );
  }
}
