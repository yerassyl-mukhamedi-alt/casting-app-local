import 'package:flutter/material.dart';
import '../../../core/app_export.dart';
import '../../../widgets/custom_image_view.dart';
import '../models/favorite_item_model.dart';

class FavoriteServiceCardWidget extends StatelessWidget {
  final FavoriteItemModel favorite;
  final VoidCallback? onCardTap;
  final VoidCallback? onFavoriteTap;

  const FavoriteServiceCardWidget({
    Key? key,
    required this.favorite,
    this.onCardTap,
    this.onFavoriteTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final service = favorite.service;
    if (service == null) return SizedBox.shrink();

    return GestureDetector(
      onTap: onCardTap,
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
                    imagePath: service.imageUrl ?? ImageConstant.imgPlaceholder,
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
                      child: Icon(
                        Icons.favorite,
                        color: appTheme.colorFF8080,
                        size: 20.h,
                      ),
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
                    service.title ?? '',
                    style: TextStyleHelper.instance.body14Bold
                        .copyWith(color: appTheme.colorFF1A1A, height: 1.29),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    '${_formatPrice(service.price ?? 0)} тенге',
                    style: TextStyleHelper.instance.body12Bold
                        .copyWith(color: appTheme.colorFFFF6B, height: 1.25),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    service.description ?? service.category?.name ?? 'Услуга',
                    style: TextStyleHelper.instance.body12Medium
                        .copyWith(color: appTheme.colorFF8080, height: 1.25),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    service.user?.name ?? 'Поставщик услуг',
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
                        '4.5',
                        style: TextStyleHelper.instance.label10Medium
                            .copyWith(color: appTheme.colorFF1A1A, height: 1.3),
                      ),
                      SizedBox(width: 8.h),
                      Text(
                        '( ${service.views ?? 0} просмотров )',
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

  String _formatPrice(int price) {
    return price.toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]} ',
    );
  }
}