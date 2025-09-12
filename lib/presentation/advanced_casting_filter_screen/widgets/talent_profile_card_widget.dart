import 'package:flutter/material.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_button.dart';
import '../../../widgets/custom_image_view.dart';
import '../models/talent_profile_model.dart';

class TalentProfileCardWidget extends StatelessWidget {
  final TalentProfileModel profile;
  final VoidCallback? onTap;
  final VoidCallback? onFavoritePressed;

  const TalentProfileCardWidget({
    Key? key,
    required this.profile,
    this.onTap,
    this.onFavoritePressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: appTheme.whiteCustom,
          borderRadius: BorderRadius.circular(17.h),
          border: Border.all(color: appTheme.colorFFE6E6),
        ),
        padding: EdgeInsets.all(16.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile Image with Favorite Button
            Container(
              height: 170.h,
              width: double.infinity,
              margin: EdgeInsets.only(bottom: 16.h),
              child: Stack(
                children: [
                  CustomImageView(
                    imagePath: profile.imagePath?.value ?? '',
                    height: 170.h,
                    width: double.infinity,
                    radius: BorderRadius.circular(17.h),
                    fit: BoxFit.cover,
                  ),
                  Positioned(
                    top: 8.h,
                    right: 8.h,
                    child: Container(
                      decoration: BoxDecoration(
                        color: appTheme.whiteCustom,
                        borderRadius: BorderRadius.circular(17.h),
                      ),
                      child: CustomButton(
                        variant: CustomButtonVariant.iconButton,
                        iconPath: ImageConstant.imgHeart,
                        width: 32.h,
                        height: 32.h,
                        padding: EdgeInsets.all(8.h),
                        onPressed: onFavoritePressed,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Profile Name
            Text(
              profile.name?.value ?? '',
              style: TextStyleHelper.instance.body14Bold2
                  .copyWith(color: appTheme.colorFF1314),
            ),
            SizedBox(height: 4.h),

            // Price (if available)
            if (profile.hasPrice?.value ?? false)
              Padding(
                padding: EdgeInsets.only(bottom: 4.h),
                child: Text(
                  profile.price?.value ?? '',
                  style: TextStyleHelper.instance.body14Bold2
                      .copyWith(color: appTheme.colorFFF68D),
                ),
              ),

            // Experience
            Text(
              profile.experience?.value ?? '',
              style: TextStyleHelper.instance.body14Medium
                  .copyWith(color: appTheme.colorFF8080),
            ),
            SizedBox(height: 4.h),

            // Location
            Text(
              profile.location?.value ?? '',
              style: TextStyleHelper.instance.body14Medium
                  .copyWith(color: appTheme.colorFF8080),
            ),
            SizedBox(height: 8.h),

            // Rating Section
            Row(
              children: [
                CustomImageView(
                  imagePath: ImageConstant.imgActionStarrate,
                  height: 23.h,
                  width: 22.h,
                ),
                SizedBox(width: 8.h),
                Text(
                  profile.rating?.value ?? '',
                  style: TextStyleHelper.instance.label10Medium
                      .copyWith(color: appTheme.colorFF1314),
                ),
                SizedBox(width: 4.h),
                Text(
                  profile.reviews?.value ?? '',
                  style: TextStyleHelper.instance.label10,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
