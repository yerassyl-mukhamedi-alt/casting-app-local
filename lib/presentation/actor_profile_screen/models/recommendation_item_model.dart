import 'package:get/get.dart';
import '../../../core/app_export.dart';

class RecommendationItemModel {
  Rx<String>? title;
  Rx<String>? price;
  Rx<String>? company;
  Rx<String>? rating;
  Rx<String>? reviewCount;
  Rx<String>? imagePath;
  Rx<bool>? isFavorite;

  RecommendationItemModel({
    this.title,
    this.price,
    this.company,
    this.rating,
    this.reviewCount,
    this.imagePath,
    this.isFavorite,
  });
}
