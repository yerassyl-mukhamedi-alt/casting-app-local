import 'package:get/get.dart';
import '../../../core/app_export.dart';

class AdvancedCastingFilterModel {
  Rx<String>? filterText;
  Rx<String>? selectedGender;
  Rx<String>? selectedAge;
  Rx<String>? selectedLanguage;
  Rx<String>? selectedAppearance;
  Rx<String>? selectedHeight;
  Rx<String>? selectedWeight;
  Rx<String>? selectedEyeColor;
  Rx<String>? selectedHairColor;
  Rx<String>? selectedClothingSize;
  Rx<String>? selectedShoeSize;
  Rx<String>? selectedBasicSkills;
  Rx<String>? selectedDrivingLicense;
  Rx<bool>? isAdvancedSearchExpanded;

  AdvancedCastingFilterModel({
    this.filterText,
    this.selectedGender,
    this.selectedAge,
    this.selectedLanguage,
    this.selectedAppearance,
    this.selectedHeight,
    this.selectedWeight,
    this.selectedEyeColor,
    this.selectedHairColor,
    this.selectedClothingSize,
    this.selectedShoeSize,
    this.selectedBasicSkills,
    this.selectedDrivingLicense,
    this.isAdvancedSearchExpanded,
  }) {
    filterText = filterText ?? ''.obs;
    selectedGender = selectedGender ?? ''.obs;
    selectedAge = selectedAge ?? ''.obs;
    selectedLanguage = selectedLanguage ?? ''.obs;
    selectedAppearance = selectedAppearance ?? ''.obs;
    selectedHeight = selectedHeight ?? ''.obs;
    selectedWeight = selectedWeight ?? ''.obs;
    selectedEyeColor = selectedEyeColor ?? ''.obs;
    selectedHairColor = selectedHairColor ?? ''.obs;
    selectedClothingSize = selectedClothingSize ?? ''.obs;
    selectedShoeSize = selectedShoeSize ?? ''.obs;
    selectedBasicSkills = selectedBasicSkills ?? ''.obs;
    selectedDrivingLicense = selectedDrivingLicense ?? ''.obs;
    isAdvancedSearchExpanded = isAdvancedSearchExpanded ?? false.obs;
  }
}
