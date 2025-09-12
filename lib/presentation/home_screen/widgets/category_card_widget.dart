import 'package:flutter/material.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_image_view.dart';
import '../models/category_model.dart';

class CategoryCardWidget extends StatelessWidget {
  final CategoryModel category;
  final VoidCallback? onTap;

  CategoryCardWidget({
    Key? key,
    required this.category,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: appTheme.colorFF4040,
          borderRadius: BorderRadius.circular(31.h),
        ),
        padding: EdgeInsets.all(24.h),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomImageView(
              imagePath: category.imagePath?.value ?? '',
              height: 98.h,
              width: 103.h,
              fit: BoxFit.cover,
            ),
            SizedBox(height: 16.h),
            Text(
              category.title?.value ?? '',
              style:
                  TextStyleHelper.instance.title18Bold.copyWith(height: 1.22),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
