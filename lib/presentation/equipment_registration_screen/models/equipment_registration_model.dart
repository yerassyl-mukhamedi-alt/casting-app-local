import 'package:get/get.dart';
import '../../../core/app_export.dart';

class EquipmentRegistrationModel {
  // General information
  Rx<String>? companyName;
  Rx<String>? phoneNumber;
  Rx<String>? email;
  Rx<String>? city;

  // Social media
  Rx<String>? instagram;
  Rx<String>? tiktok;

  // Equipment information
  Rx<String>? category;
  Rx<String>? equipmentName;
  Rx<String>? shortDescription;
  Rx<String>? technicalSpecs;
  Rx<String>? costPerShift;
  Rx<String>? equipmentPhoto;

  EquipmentRegistrationModel({
    this.companyName,
    this.phoneNumber,
    this.email,
    this.city,
    this.instagram,
    this.tiktok,
    this.category,
    this.equipmentName,
    this.shortDescription,
    this.technicalSpecs,
    this.costPerShift,
    this.equipmentPhoto,
  }) {
    companyName = companyName ?? ''.obs;
    phoneNumber = phoneNumber ?? ''.obs;
    email = email ?? ''.obs;
    city = city ?? ''.obs;
    instagram = instagram ?? ''.obs;
    tiktok = tiktok ?? ''.obs;
    category = category ?? ''.obs;
    equipmentName = equipmentName ?? ''.obs;
    shortDescription = shortDescription ?? ''.obs;
    technicalSpecs = technicalSpecs ?? ''.obs;
    costPerShift = costPerShift ?? ''.obs;
    equipmentPhoto = equipmentPhoto ?? ''.obs;
  }
}
