import 'package:get/get.dart';
import '../../../core/app_export.dart';

class BlogArticleModel {
  Rx<String>? id;
  Rx<String>? title;
  Rx<String>? excerpt;
  Rx<String>? content;
  Rx<String>? imageUrl;
  Rx<String>? type;
  Rx<String>? publishedAt;
  Rx<bool>? isFeatured;

  BlogArticleModel({
    this.id,
    this.title,
    this.excerpt,
    this.content,
    this.imageUrl,
    this.type,
    this.publishedAt,
    this.isFeatured,
  });
}
