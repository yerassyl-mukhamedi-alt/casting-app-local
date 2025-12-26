import 'package:flutter/material.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_image_view.dart';
import '../models/service_card_model.dart';

class ServiceCardWidget extends StatelessWidget {
  final ServiceCardModel service;
  final VoidCallback? onCardTap;
  final VoidCallback? onFavoriteTap;
  final VoidCallback? onPromoteTap;
  final bool showPromoteButton;

  ServiceCardWidget({
    Key? key,
    required this.service,
    this.onCardTap,
    this.onFavoriteTap,
    this.onPromoteTap,
    this.showPromoteButton = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onCardTap,
      child: Container(
        decoration: BoxDecoration(
          color: appTheme.whiteCustom,
          borderRadius: BorderRadius.circular(17.h),
          border: Border.all(color: appTheme.colorFFE5E5),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image Section
            Container(
              height: 170.h,
              width: double.infinity,
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(17.h),
                      topRight: Radius.circular(17.h),
                    ),
                    child: CustomImageView(
                      imagePath: service.imagePath?.value ?? '',
                      height: 170.h,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    top: 8.h,
                    right: 8.h,
                    child: GestureDetector(
                      onTap: onFavoriteTap,
                      child: Container(
                        height: 34.h,
                        width: 34.h,
                        decoration: BoxDecoration(
                          color: appTheme.whiteCustom,
                          borderRadius: BorderRadius.circular(17.h),
                        ),
                        child: Center(
                          child: Obx(() => CustomImageView(
                                imagePath: (service.isFavorite?.value ?? false)
                                    ? ImageConstant.imgHeartFilled
                                    : ImageConstant.imgHeart,
                                height: 19.h,
                                width: 19.h,
                              )),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Content Section
            Expanded(
              child: Padding(
                padding: EdgeInsets.all(12.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                  Text(
                    service.name?.value ?? '',
                    style: TextStyleHelper.instance.body14Bold,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    service.price?.value ?? '',
                    style: TextStyleHelper.instance.body14Bold
                        .copyWith(color: appTheme.colorFFFF6B),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    service.experience?.value ?? '',
                    style: TextStyleHelper.instance.body14Medium
                        .copyWith(color: appTheme.colorFF8080),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    service.location?.value ?? '',
                    style: TextStyleHelper.instance.body14Medium
                        .copyWith(color: appTheme.colorFF8080),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 8.h),
                  Row(
                    children: [
                      CustomImageView(
                        imagePath: ImageConstant.imgActionStarrate,
                        height: 22.h,
                        width: 23.h,
                      ),
                      SizedBox(width: 4.h),
                      Text(
                        service.rating?.value ?? '',
                        style: TextStyleHelper.instance.label10Medium,
                      ),
                      SizedBox(width: 4.h),
                      Expanded(
                        child: Text(
                          service.reviews?.value ?? '',
                          style: TextStyleHelper.instance.label10Regular,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  // Promote button for My Services
                  if (showPromoteButton) ...[
                    SizedBox(height: 8.h),
                    GestureDetector(
                      onTap: onPromoteTap,
                      child: Container(
                        width: double.infinity,
                        padding: EdgeInsets.symmetric(vertical: 8.h),
                        decoration: BoxDecoration(
                          color: appTheme.colorFF8080,
                          borderRadius: BorderRadius.circular(8.h),
                        ),
                        child: Center(
                          child: Text(
                            'Продвигать',
                            style: TextStyleHelper.instance.body12Bold.copyWith(
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            ),
          ],
        ),
      ),
    );
  }
}
