import 'package:flutter/material.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_image_view.dart';
import '../models/offer_model.dart';

class OfferCardWidget extends StatelessWidget {
  final OfferModel offer;
  final VoidCallback? onTap;
  final VoidCallback? onFavoriteToggle;

  OfferCardWidget({
    Key? key,
    required this.offer,
    this.onTap,
    this.onFavoriteToggle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: appTheme.whiteCustom,
          borderRadius: BorderRadius.circular(17.h),
          border: Border.all(color: appTheme.colorFFE0E0),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(17.h),
                    topRight: Radius.circular(17.h),
                  ),
                  child: CustomImageView(
                    imagePath: offer.imagePath?.value ?? '',
                    height: 170.h,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  top: 8.h,
                  right: 8.h,
                  child: GestureDetector(
                    onTap: onFavoriteToggle,
                    child: Container(
                      padding: EdgeInsets.all(8.h),
                      decoration: BoxDecoration(
                        color: appTheme.whiteCustom.withAlpha(230),
                        borderRadius: BorderRadius.circular(20.h),
                        boxShadow: [
                          BoxShadow(
                            color: appTheme.blackCustom.withAlpha(25),
                            blurRadius: 4.h,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Obx(() => Icon(
                        (offer.isFavorite?.value ?? false)
                            ? Icons.favorite
                            : Icons.favorite_border,
                        color: (offer.isFavorite?.value ?? false)
                            ? appTheme.colorFF8080
                            : appTheme.colorFF8080.withAlpha(128),
                        size: 20.h,
                      )),
                    ),
                  ),
                ),
                // Promotion badge
                if (offer.promotionLevel?.value != null)
                  Positioned(
                    top: 8.h,
                    left: 8.h,
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 12.h, vertical: 6.h),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: _getPromotionColors(offer.promotionLevel!.value),
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(12.h),
                        boxShadow: [
                          BoxShadow(
                            color: _getPromotionColors(offer.promotionLevel!.value)[0].withOpacity(0.4),
                            blurRadius: 8.h,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            _getPromotionIcon(offer.promotionLevel!.value),
                            color: Colors.white,
                            size: 14.h,
                          ),
                          SizedBox(width: 4.h),
                          Text(
                            offer.promotionLevel!.value,
                            style: TextStyleHelper.instance.body12Bold.copyWith(
                              color: Colors.white,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
            Padding(
              padding: EdgeInsets.all(12.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    offer.title?.value ?? '',
                    style: TextStyleHelper.instance.body14Bold
                        .copyWith(color: appTheme.colorFF1A1A, height: 1.29),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    offer.price?.value ?? '',
                    style: TextStyleHelper.instance.body12Bold
                        .copyWith(color: appTheme.colorFFFF6B, height: 1.25),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    offer.subtitle?.value ?? '',
                    style: TextStyleHelper.instance.body12Medium
                        .copyWith(color: appTheme.colorFF8080, height: 1.25),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    offer.location?.value ?? '',
                    style: TextStyleHelper.instance.body12Medium
                        .copyWith(color: appTheme.colorFF8080, height: 1.25),
                  ),
                  SizedBox(height: 8.h),
                  Row(
                    children: [
                      CustomImageView(
                        imagePath: ImageConstant.imgActionStarrate,
                        height: 22.h,
                        width: 23.h,
                      ),
                      SizedBox(width: 8.h),
                      Text(
                        '${offer.rating?.value ?? 0}',
                        style: TextStyleHelper.instance.label10Medium
                            .copyWith(color: appTheme.colorFF1A1A, height: 1.3),
                      ),
                      SizedBox(width: 8.h),
                      Text(
                        '( ${offer.reviewCount?.value ?? ''} )',
                        style: TextStyleHelper.instance.label10Regular
                            .copyWith(height: 1.3),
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
  
  List<Color> _getPromotionColors(String level) {
    switch (level.toUpperCase()) {
      case 'VIP':
        return [Color(0xFFFFD700), Color(0xFFFFB400)]; // Gold gradient
      case 'PREMIUM':
        return [Color(0xFF7C4DFF), Color(0xFF536DFE)]; // Purple gradient
      case 'BASIC':
        return [Color(0xFF4CAF50), Color(0xFF45A049)]; // Green gradient
      default:
        return [appTheme.colorFF8080, appTheme.colorFFFF6B];
    }
  }
  
  IconData _getPromotionIcon(String level) {
    switch (level.toUpperCase()) {
      case 'VIP':
        return Icons.stars;
      case 'PREMIUM':
        return Icons.star;
      case 'BASIC':
        return Icons.star_border;
      default:
        return Icons.trending_up;
    }
  }
}
