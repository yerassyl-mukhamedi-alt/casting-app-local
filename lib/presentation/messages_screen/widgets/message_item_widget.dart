import 'package:flutter/material.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_image_view.dart';
import '../models/message_item_model.dart';

class MessageItemWidget extends StatelessWidget {
  final MessageItemModel messageModel;
  final VoidCallback? onTap;

  MessageItemWidget({
    Key? key,
    required this.messageModel,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 45.h,
        padding: EdgeInsets.symmetric(horizontal: 0.h),
        child: Row(
          children: [
            CustomImageView(
              imagePath: messageModel.avatar?.value ?? '',
              height: 45.h,
              width: 45.h,
              radius: BorderRadius.circular(22.h),
            ),
            SizedBox(width: 9.h),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    messageModel.name?.value ?? '',
                    style: TextStyleHelper
                        .instance.body14SemiBoldMontserratAlternates
                        .copyWith(height: 1.28),
                  ),
                  SizedBox(height: 1.h),
                  Text(
                    messageModel.lastMessage?.value ?? '',
                    style: TextStyleHelper
                        .instance.bodyTextSemiBoldMontserratAlternates
                        .copyWith(
                            color: messageModel.isPhotoMessage?.value ?? false
                                ? appTheme.whiteCustom
                                : appTheme.colorFF7B7B,
                            height: messageModel.isPhotoMessage?.value ?? false
                                ? 1.23
                                : 1.25),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  messageModel.time?.value ?? '',
                  style: TextStyleHelper.instance.body12SemiBoldMontserrat
                      .copyWith(
                          color: messageModel.hasNotification?.value ?? false
                              ? Color(0xFFF78D2E)
                              : appTheme.colorFF7B7B,
                          height: 1.25),
                ),
                if (messageModel.hasNotification?.value ?? false) ...[
                  SizedBox(height: 4.h),
                  Container(
                    height: 18.h,
                    width: 19.h,
                    decoration: BoxDecoration(
                      color: appTheme.colorFFF78D,
                      borderRadius: BorderRadius.circular(9.h),
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}
