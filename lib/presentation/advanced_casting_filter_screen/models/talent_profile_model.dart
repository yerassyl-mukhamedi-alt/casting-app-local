import 'package:get/get.dart';
import '../../../core/app_export.dart';

class TalentProfileModel {
  Rx<String>? id;
  Rx<String>? name;
  Rx<String>? price;
  Rx<String>? experience;
  Rx<String>? location;
  Rx<String>? rating;
  Rx<String>? reviews;
  Rx<String>? imagePath;
  Rx<bool>? isFavorite;
  Rx<bool>? hasPrice;

  TalentProfileModel({
    this.id,
    this.name,
    this.price,
    this.experience,
    this.location,
    this.rating,
    this.reviews,
    this.imagePath,
    this.isFavorite,
    this.hasPrice,
  }) {
    id = id ?? ''.obs;
    name = name ?? ''.obs;
    price = price ?? ''.obs;
    experience = experience ?? ''.obs;
    location = location ?? ''.obs;
    rating = rating ?? ''.obs;
    reviews = reviews ?? ''.obs;
    imagePath = imagePath ?? ''.obs;
    isFavorite = isFavorite ?? false.obs;
    hasPrice = hasPrice ?? true.obs;
  }
}
