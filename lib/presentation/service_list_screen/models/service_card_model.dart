import 'package:get/get.dart';
import '../../../core/app_export.dart';

class ServiceCardModel {
  Rx<String>? id;
  Rx<String>? name;
  Rx<String>? price;
  Rx<String>? experience;
  Rx<String>? location;
  Rx<String>? rating;
  Rx<String>? reviews;
  Rx<String>? imagePath;
  Rx<bool>? isFavorite;

  ServiceCardModel({
    this.id,
    this.name,
    this.price,
    this.experience,
    this.location,
    this.rating,
    this.reviews,
    this.imagePath,
    this.isFavorite,
  });
}
