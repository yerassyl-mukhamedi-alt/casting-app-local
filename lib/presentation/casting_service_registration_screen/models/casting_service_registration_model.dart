import 'package:get/get.dart';
import 'package:file_picker/file_picker.dart';
import '../../../core/app_export.dart';

class CastingServiceRegistrationModel {
  Rx<String>? firstName;
  Rx<String>? lastName;
  Rx<String>? patronymic;
  Rx<String>? gender;
  Rx<String>? birthDate;
  Rx<String>? citizenship;
  Rx<String>? nationality;
  Rx<String>? location;
  Rx<String>? shift;
  Rx<String>? shiftPrice;
  Rx<String>? phone;
  Rx<String>? email;
  Rx<String>? instagram;
  Rx<String>? tiktok;
  Rx<String>? otherLanguages;
  Rx<String>? appearanceType;
  Rx<String>? height;
  Rx<String>? weight;
  Rx<String>? clothingSize;
  Rx<String>? shoeSize;
  Rx<String>? eyeColor;
  Rx<String>? hairColor;
  Rx<String>? sportsType;
  Rx<String>? danceType;
  Rx<String>? instrumentType;
  Rx<String>? otherSkills;
  Rx<String>? aboutMe;
  Rx<List<PlatformFile>>? photos;
  Rx<List<PlatformFile>>? portfolio;

  CastingServiceRegistrationModel({
    this.firstName,
    this.lastName,
    this.patronymic,
    this.gender,
    this.birthDate,
    this.citizenship,
    this.nationality,
    this.location,
    this.shift,
    this.shiftPrice,
    this.phone,
    this.email,
    this.instagram,
    this.tiktok,
    this.otherLanguages,
    this.appearanceType,
    this.height,
    this.weight,
    this.clothingSize,
    this.shoeSize,
    this.eyeColor,
    this.hairColor,
    this.sportsType,
    this.danceType,
    this.instrumentType,
    this.otherSkills,
    this.aboutMe,
    this.photos,
    this.portfolio,
  });
}
