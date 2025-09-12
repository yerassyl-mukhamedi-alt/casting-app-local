import 'package:get/get.dart';
import '../../../core/app_export.dart';

class OfferModel {
  Rx<String>? id;
  Rx<String>? title;
  Rx<String>? price;
  Rx<String>? subtitle;
  Rx<String>? location;
  Rx<double>? rating;
  Rx<String>? reviewCount;
  Rx<String>? imagePath;
  Rx<bool>? isFavorite;
  Rx<String>? promotionLevel; // 'VIP', 'PREMIUM', 'BASIC', or null

  OfferModel({
    this.id,
    this.title,
    this.price,
    this.subtitle,
    this.location,
    this.rating,
    this.reviewCount,
    this.imagePath,
    this.isFavorite,
    this.promotionLevel,
  });
}
