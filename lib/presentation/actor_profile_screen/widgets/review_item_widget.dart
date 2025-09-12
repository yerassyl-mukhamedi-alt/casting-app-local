import 'package:flutter/material.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_image_view.dart';
import '../models/review_item_model.dart';

class ReviewItemWidget extends StatelessWidget {
  final ReviewItemModel review;

  const ReviewItemWidget({
    Key? key,
    required this.review,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    review.reviewerName?.value ?? '',
                    style: TextStyleHelper.instance.body14Bold2,
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    review.reviewerRole?.value ?? '',
                    style: TextStyleHelper.instance.body14
                        .copyWith(color: appTheme.colorFF6B72),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Row(
                  children: List.generate(
                    review.rating?.value ?? 0,
                    (index) => Container(
                      width: 12.h,
                      height: 12.h,
                      margin: EdgeInsets.only(left: 4.h),
                      decoration: BoxDecoration(
                        color: appTheme.colorFFFF7A,
                        borderRadius: BorderRadius.circular(6.h),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  review.date?.value ?? '',
                  style: TextStyleHelper.instance.body12Medium
                      .copyWith(color: appTheme.colorFF6B72),
                ),
              ],
            ),
          ],
        ),
        SizedBox(height: 12.h),
        Align(
          alignment: Alignment.centerLeft,
          child: Text(
            review.reviewText?.value ?? '',
            style: TextStyleHelper.instance.body14
                .copyWith(color: appTheme.colorFF4B55),
          ),
        ),
        SizedBox(height: 12.h),
        Row(
          children: List.generate(
            review.images?.length ?? 0,
            (index) => Container(
              width: 44.h,
              height: 44.h,
              margin: EdgeInsets.only(right: 4.h),
              decoration: BoxDecoration(
                color: appTheme.colorFFE5E7,
                borderRadius: BorderRadius.circular(4.h),
              ),
              child: CustomImageView(
                imagePath: review.images?[index] ?? '',
                height: 44.h,
                width: 44.h,
                fit: BoxFit.cover,
                radius: BorderRadius.circular(4.h),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
