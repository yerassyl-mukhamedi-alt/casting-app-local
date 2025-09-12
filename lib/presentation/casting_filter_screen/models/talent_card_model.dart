import 'package:get/get.dart';
import '../../../core/app_export.dart';

class TalentCardModel {
  Rx<String>? id;
  Rx<String>? name;
  Rx<String>? price;
  Rx<String>? experience;
  Rx<String>? location;
  Rx<String>? rating;
  Rx<String>? reviews;
  Rx<String>? image;
  Rx<bool>? isFavorite;
  Rx<bool>? showPrice;

  TalentCardModel({
    this.id,
    this.name,
    this.price,
    this.experience,
    this.location,
    this.rating,
    this.reviews,
    this.image,
    this.isFavorite,
    this.showPrice,
  });
}
