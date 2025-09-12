import 'package:flutter/material.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_image_view.dart';
import '../controller/actor_profile_controller.dart';
import '../models/recommendation_item_model.dart';

class RecommendationItemWidget extends StatelessWidget {
  final RecommendationItemModel recommendation;

  const RecommendationItemWidget({
    Key? key,
    required this.recommendation,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var controller = Get.find<ActorProfileController>();

    return Container(
      decoration: BoxDecoration(
        color: appTheme.whiteCustom,
        border: Border.all(color: appTheme.colorFFE5E7),
        borderRadius: BorderRadius.circular(16.h),
      ),
      padding: EdgeInsets.all(12.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              CustomImageView(
                imagePath: recommendation.imagePath?.value ?? '',
                height: 170.h,
                width: double.infinity,
                fit: BoxFit.cover,
                radius: BorderRadius.circular(16.h),
              ),
              Positioned(
                top: 8.h,
                right: 8.h,
                child: GestureDetector(
                  onTap: () {
                    controller.toggleRecommendationFavorite(recommendation);
                  },
                  child: Container(
                    width: 32.h,
                    height: 32.h,
                    decoration: BoxDecoration(
                      color: appTheme.whiteCustom,
                      borderRadius: BorderRadius.circular(16.h),
                    ),
                    child: Center(
                      child: Obx(() => CustomImageView(
                            imagePath:
                                (recommendation.isFavorite?.value ?? false)
                                    ? ImageConstant.imgHeartFilled
                                    : ImageConstant.imgHeart,
                            height: 20.h,
                            width: 20.h,
                          )),
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          Text(
            recommendation.title?.value ?? '',
            style: TextStyleHelper.instance.body14Bold2,
          ),
          SizedBox(height: 4.h),
          Text(
            recommendation.price?.value ?? '',
            style: TextStyleHelper.instance.body14Bold2
                .copyWith(color: appTheme.colorFFFF7A),
          ),
          SizedBox(height: 4.h),
          Text(
            recommendation.company?.value ?? '',
            style: TextStyleHelper.instance.body14Medium
                .copyWith(color: appTheme.colorFF6B72),
          ),
          SizedBox(height: 8.h),
          Row(
            children: [
              CustomImageView(
                imagePath: ImageConstant.imgActionStarrate,
                height: 24.h,
                width: 24.h,
              ),
              SizedBox(width: 4.h),
              Text(
                recommendation.rating?.value ?? '',
                style: TextStyleHelper.instance.body12Medium,
              ),
              SizedBox(width: 4.h),
              Text(
                recommendation.reviewCount?.value ?? '',
                style: TextStyleHelper.instance.body12
                    .copyWith(color: appTheme.colorFF6B72),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
