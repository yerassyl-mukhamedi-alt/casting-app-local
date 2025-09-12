import 'package:get/get.dart';
import '../../../core/app_export.dart';

class ActorProfileModel {
  Rx<String>? name;
  Rx<String>? rating;
  Rx<String>? price;
  Rx<String>? instagramHandle;
  Rx<String>? socialHandle;
  Rx<String>? bio;
  Rx<String>? skills;
  Rx<bool>? isFullBioVisible;

  ActorProfileModel({
    this.name,
    this.rating,
    this.price,
    this.instagramHandle,
    this.socialHandle,
    this.bio,
    this.skills,
    this.isFullBioVisible,
  });
}
