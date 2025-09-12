import 'package:get/get.dart';
import 'package:file_picker/file_picker.dart';
import '../../../core/app_export.dart';

class AnimalRegistrationModel {
  // General Information
  Rx<String>? companyName;
  Rx<String>? phone;
  Rx<String>? email;
  Rx<String>? location;

  // Social Media
  Rx<String>? instagram;
  Rx<String>? tiktok;

  // Animal Information
  Rx<String>? selectedCategory;
  Rx<String>? animalType;
  Rx<String>? breed;
  Rx<String>? ageGender;
  Rx<String>? sizeWeight;
  Rx<String>? color;
  Rx<String>? filmingExperience;
  Rx<String>? additionalInfo;
  Rx<String>? price;
  Rx<List<PlatformFile>>? selectedFiles;

  AnimalRegistrationModel({
    this.companyName,
    this.phone,
    this.email,
    this.location,
    this.instagram,
    this.tiktok,
    this.selectedCategory,
    this.animalType,
    this.breed,
    this.ageGender,
    this.sizeWeight,
    this.color,
    this.filmingExperience,
    this.additionalInfo,
    this.price,
    this.selectedFiles,
  }) {
    companyName = companyName ?? ''.obs;
    phone = phone ?? ''.obs;
    email = email ?? ''.obs;
    location = location ?? ''.obs;
    instagram = instagram ?? ''.obs;
    tiktok = tiktok ?? ''.obs;
    selectedCategory = selectedCategory ?? ''.obs;
    animalType = animalType ?? ''.obs;
    breed = breed ?? ''.obs;
    ageGender = ageGender ?? ''.obs;
    sizeWeight = sizeWeight ?? ''.obs;
    color = color ?? ''.obs;
    filmingExperience = filmingExperience ?? ''.obs;
    additionalInfo = additionalInfo ?? ''.obs;
    price = price ?? ''.obs;
    selectedFiles = selectedFiles ??
        Rx<List<PlatformFile>>(
            <PlatformFile>[]); // Modified: Fixed type mismatch by using Rx constructor
  }
}
