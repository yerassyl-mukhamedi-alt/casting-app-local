import 'package:flutter/material.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_image_view.dart';
import '../models/blog_article_model.dart';

class BlogArticleWidget extends StatelessWidget {
  final BlogArticleModel article;
  final VoidCallback? onTap;

  BlogArticleWidget({
    Key? key,
    required this.article,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 163.h,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomImageView(
              imagePath: article.imageUrl?.value ?? ImageConstant.imgMask,
              height: 115.h,
              width: 163.h,
              fit: BoxFit.cover,
            ),
            SizedBox(height: 12.h),
            Text(
              article.title?.value ?? '',
              style: TextStyleHelper.instance.label10Bold.copyWith(height: 1.6),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: 8.h),
            Row(
              children: [
                Text(
                  article.type?.value ?? 'ADVICE',
                  style: TextStyleHelper.instance.label10Medium
                      .copyWith(color: appTheme.colorFF8080, height: 1.3),
                ),
                SizedBox(width: 8.h),
                Expanded(
                  child: Text(
                    _formatDate(article.publishedAt?.value ?? ''),
                    style: TextStyleHelper.instance.label10Medium
                        .copyWith(color: appTheme.colorFF8080, height: 1.3),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(String dateString) {
    if (dateString.isEmpty) return '';
    
    try {
      final date = DateTime.parse(dateString);
      final months = [
        'янв', 'фев', 'мар', 'апр', 'май', 'июн',
        'июл', 'авг', 'сен', 'окт', 'ноя', 'дек'
      ];
      return '${months[date.month - 1]} ${date.day}, ${date.year}';
    } catch (e) {
      return dateString;
    }
  }
}
