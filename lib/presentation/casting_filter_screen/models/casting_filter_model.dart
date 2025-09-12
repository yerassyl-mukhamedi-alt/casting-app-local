import 'package:get/get.dart';
import '../../../core/app_export.dart';

class CastingFilterModel {
  Rx<String>? filterText;
  Rx<String>? selectedGender;
  Rx<String>? selectedAge;
  Rx<String>? selectedLanguage;
  Rx<String>? selectedAppearanceType;
  Rx<String>? selectedHeight;
  Rx<String>? selectedWeight;
  Rx<String>? selectedEyeColor;
  Rx<String>? selectedHairColor;
  Rx<String>? selectedClothingSize;
  Rx<String>? selectedShoeSize;
  Rx<String>? selectedMainSkills;
  Rx<String>? selectedDrivingSkills;
  Rx<bool>? isAdvancedSearchVisible;

  CastingFilterModel({
    this.filterText,
    this.selectedGender,
    this.selectedAge,
    this.selectedLanguage,
    this.selectedAppearanceType,
    this.selectedHeight,
    this.selectedWeight,
    this.selectedEyeColor,
    this.selectedHairColor,
    this.selectedClothingSize,
    this.selectedShoeSize,
    this.selectedMainSkills,
    this.selectedDrivingSkills,
    this.isAdvancedSearchVisible,
  });
}
