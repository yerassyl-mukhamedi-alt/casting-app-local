import 'package:get/get.dart';
import 'package:file_picker/file_picker.dart';
import '../../../core/app_export.dart';

/// This class is used in the [SpecialistRegistrationScreen] screen with GetX.

class SpecialistRegistrationModel {
  Rx<String>? firstName;
  Rx<String>? lastName;
  Rx<String>? patronymic;
  Rx<String>? gender;
  Rx<String>? birthDate;
  Rx<String>? location;
  Rx<String>? phone;
  Rx<String>? email;
  Rx<String>? instagram;
  Rx<String>? tiktok;
  RxList<String>? selectedLanguages;
  Rx<String>? otherLanguages;
  Rx<String>? activityType;
  Rx<String>? workExperience;
  Rx<String>? skills;
  Rx<String>? about;
  RxList<PlatformFile>? photos;
  RxList<PlatformFile>? portfolio;

  SpecialistRegistrationModel({
    this.firstName,
    this.lastName,
    this.patronymic,
    this.gender,
    this.birthDate,
    this.location,
    this.phone,
    this.email,
    this.instagram,
    this.tiktok,
    this.selectedLanguages,
    this.otherLanguages,
    this.activityType,
    this.workExperience,
    this.skills,
    this.about,
    this.photos,
    this.portfolio,
  });
}
