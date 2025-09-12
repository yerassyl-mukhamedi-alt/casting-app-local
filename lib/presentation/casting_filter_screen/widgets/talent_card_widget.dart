import 'package:flutter/material.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_image_view.dart';
import '../models/talent_card_model.dart';

class TalentCardWidget extends StatelessWidget {
  final TalentCardModel talentModel;
  final VoidCallback? onFavoriteTap;
  final VoidCallback? onCardTap;

  TalentCardWidget({
    Key? key,
    required this.talentModel,
    this.onFavoriteTap,
    this.onCardTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onCardTap,
      child: Container(
        width: 182.h,
        height: 307.h,
        padding: EdgeInsets.all(10.h),
        decoration: BoxDecoration(
          color: appTheme.whiteCustom,
          border: Border.all(color: appTheme.colorFFE6E6),
          borderRadius: BorderRadius.circular(17.h),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image with favorite button
            Container(
              height: 182.h,
              width: 170.h,
              child: Stack(
                children: [
                  CustomImageView(
                    imagePath: talentModel.image?.value ?? '',
                    height: 182.h,
                    width: 170.h,
                    fit: BoxFit.cover,
                    radius: BorderRadius.circular(17.h),
                  ),
                  Positioned(
                    top: 9.h,
                    right: 9.h,
                    child: Obx(() => GestureDetector(
                          onTap: onFavoriteTap,
                          child: Container(
                            height: 34.h,
                            width: 34.h,
                            decoration: BoxDecoration(
                              color: appTheme.whiteCustom,
                              borderRadius: BorderRadius.circular(17.h),
                              boxShadow: [
                                BoxShadow(
                                  color: appTheme.blackCustom.withAlpha(26),
                                  blurRadius: 4.h,
                                  offset: Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Center(
                              child: CustomImageView(
                                imagePath:
                                    (talentModel.isFavorite?.value ?? false)
                                        ? ImageConstant.imgHeartFilled
                                        : ImageConstant.imgHeart,
                                height: 16.h,
                                width: 16.h,
                              ),
                            ),
                          ),
                        )),
                  ),
                ],
              ),
            ),

            SizedBox(height: 12.h),

            // Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Name
                  Text(
                    talentModel.name?.value ?? '',
                    style: TextStyleHelper.instance.body14Bold2
                        .copyWith(color: appTheme.colorFF1314),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),

                  SizedBox(height: 4.h),

                  // Price (if available)
                  Obx(
                    () => (talentModel.showPrice?.value ?? false) &&
                            talentModel.price?.value != null
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                talentModel.price?.value ?? '',
                                style: TextStyleHelper.instance.body14Bold2
                                    .copyWith(color: appTheme.colorFFF68D),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              SizedBox(height: 4.h),
                            ],
                          )
                        : SizedBox.shrink(),
                  ),

                  // Experience
                  Text(
                    talentModel.experience?.value ?? '',
                    style: TextStyleHelper.instance.body14Medium
                        .copyWith(color: appTheme.colorFF8080),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),

                  SizedBox(height: 4.h),

                  // Location
                  Text(
                    talentModel.location?.value ?? '',
                    style: TextStyleHelper.instance.body14Medium
                        .copyWith(color: appTheme.colorFF8080),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),

                  SizedBox(height: 4.h),

                  // Rating
                  Row(
                    children: [
                      CustomImageView(
                        imagePath: ImageConstant.imgActionStarrate,
                        height: 22.h,
                        width: 22.h,
                      ),
                      SizedBox(width: 5.h),
                      Text(
                        talentModel.rating?.value ?? '',
                        style: TextStyleHelper.instance.label10Medium
                            .copyWith(color: appTheme.colorFF1314),
                      ),
                      SizedBox(width: 5.h),
                      Expanded(
                        child: Text(
                          talentModel.reviews?.value ?? '',
                          style: TextStyleHelper.instance.label10Regular,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
