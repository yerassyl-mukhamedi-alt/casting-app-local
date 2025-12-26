import 'package:flutter/material.dart';

import '../../../core/app_export.dart';
import '../models/advanced_casting_filter_model.dart';
import '../models/filter_option_model.dart';
import '../models/talent_profile_model.dart';
import '../models/vehicle_type_model.dart';

class AdvancedCastingFilterController extends GetxController {
  late TextEditingController filterController;

  // Model instance
  Rx<AdvancedCastingFilterModel> advancedCastingFilterModel =
      AdvancedCastingFilterModel().obs;

  // Observable lists
  RxList<TalentProfileModel> talentProfiles = <TalentProfileModel>[].obs;
  RxList<FilterOptionModel> genderOptions = <FilterOptionModel>[].obs;
  RxList<FilterOptionModel> ageOptions = <FilterOptionModel>[].obs;
  RxList<FilterOptionModel> languageOptions = <FilterOptionModel>[].obs;
  RxList<FilterOptionModel> appearanceOptions = <FilterOptionModel>[].obs;
  RxList<FilterOptionModel> heightOptions = <FilterOptionModel>[].obs;
  RxList<FilterOptionModel> weightOptions = <FilterOptionModel>[].obs;
  RxList<FilterOptionModel> eyeColorOptions = <FilterOptionModel>[].obs;
  RxList<FilterOptionModel> hairColorOptions = <FilterOptionModel>[].obs;
  RxList<FilterOptionModel> clothingSizeOptions = <FilterOptionModel>[].obs;
  RxList<FilterOptionModel> shoeSizeOptions = <FilterOptionModel>[].obs;
  RxList<FilterOptionModel> basicSkillsOptions = <FilterOptionModel>[].obs;
  RxList<FilterOptionModel> drivingLicenseOptions = <FilterOptionModel>[].obs;
  RxList<VehicleTypeModel> vehicleTypes = <VehicleTypeModel>[].obs;
  RxList<RxString> licenseCategories = <RxString>[].obs;

  // State variables
  RxBool isAdvancedSearchExpanded = false.obs;
  RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    filterController = TextEditingController();
    advancedCastingFilterModel.value = AdvancedCastingFilterModel();
    initializeFilterOptions();
    loadSampleData();
  }

  @override
  void onClose() {
    filterController.dispose();
    super.onClose();
  }

  void initializeFilterOptions() {
    // Initialize gender options
    genderOptions.value = [
      FilterOptionModel(value: 'male'.obs, text: 'Мужской'.obs),
      FilterOptionModel(value: 'female'.obs, text: 'Женский'.obs),
    ];

    // Initialize age options
    ageOptions.value = [
      FilterOptionModel(value: '18-25'.obs, text: '18-25'.obs),
      FilterOptionModel(value: '26-35'.obs, text: '26-35'.obs),
      FilterOptionModel(value: '36-45'.obs, text: '36-45'.obs),
      FilterOptionModel(value: '46+'.obs, text: '46+'.obs),
    ];

    // Initialize language options
    languageOptions.value = [
      FilterOptionModel(value: 'uzbek'.obs, text: 'Узбекский'.obs),
      FilterOptionModel(value: 'russian'.obs, text: 'Русский'.obs),
      FilterOptionModel(value: 'english'.obs, text: 'Английский'.obs),
    ];

    // Initialize appearance options
    appearanceOptions.value = [
      FilterOptionModel(value: 'european'.obs, text: 'Европейский'.obs),
      FilterOptionModel(value: 'asian'.obs, text: 'Азиатский'.obs),
      FilterOptionModel(value: 'mixed'.obs, text: 'Смешанный'.obs),
    ];

    // Initialize height options
    heightOptions.value = [
      FilterOptionModel(value: '150-160'.obs, text: '150-160 см'.obs),
      FilterOptionModel(value: '160-170'.obs, text: '160-170 см'.obs),
      FilterOptionModel(value: '170-180'.obs, text: '170-180 см'.obs),
      FilterOptionModel(value: '180+'.obs, text: '180+ см'.obs),
    ];

    // Initialize weight options
    weightOptions.value = [
      FilterOptionModel(value: '40-50'.obs, text: '40-50 кг'.obs),
      FilterOptionModel(value: '50-60'.obs, text: '50-60 кг'.obs),
      FilterOptionModel(value: '60-70'.obs, text: '60-70 кг'.obs),
      FilterOptionModel(value: '70+'.obs, text: '70+ кг'.obs),
    ];

    // Initialize eye color options
    eyeColorOptions.value = [
      FilterOptionModel(value: 'brown'.obs, text: 'Карие'.obs),
      FilterOptionModel(value: 'blue'.obs, text: 'Голубые'.obs),
      FilterOptionModel(value: 'green'.obs, text: 'Зеленые'.obs),
      FilterOptionModel(value: 'gray'.obs, text: 'Серые'.obs),
    ];

    // Initialize hair color options
    hairColorOptions.value = [
      FilterOptionModel(value: 'black'.obs, text: 'Черные'.obs),
      FilterOptionModel(value: 'brown'.obs, text: 'Коричневые'.obs),
      FilterOptionModel(value: 'blonde'.obs, text: 'Блондин'.obs),
      FilterOptionModel(value: 'red'.obs, text: 'Рыжие'.obs),
    ];

    // Initialize clothing size options
    clothingSizeOptions.value = [
      FilterOptionModel(value: 'xs'.obs, text: 'XS'.obs),
      FilterOptionModel(value: 's'.obs, text: 'S'.obs),
      FilterOptionModel(value: 'm'.obs, text: 'M'.obs),
      FilterOptionModel(value: 'l'.obs, text: 'L'.obs),
      FilterOptionModel(value: 'xl'.obs, text: 'XL'.obs),
    ];

    // Initialize shoe size options
    shoeSizeOptions.value = [
      FilterOptionModel(value: '36'.obs, text: '36'.obs),
      FilterOptionModel(value: '37'.obs, text: '37'.obs),
      FilterOptionModel(value: '38'.obs, text: '38'.obs),
      FilterOptionModel(value: '39'.obs, text: '39'.obs),
      FilterOptionModel(value: '40'.obs, text: '40'.obs),
      FilterOptionModel(value: '41'.obs, text: '41'.obs),
      FilterOptionModel(value: '42'.obs, text: '42'.obs),
      FilterOptionModel(value: '43'.obs, text: '43'.obs),
      FilterOptionModel(value: '44'.obs, text: '44'.obs),
      FilterOptionModel(value: '45'.obs, text: '45'.obs),
    ];

    // Initialize basic skills options
    basicSkillsOptions.value = [
      FilterOptionModel(value: 'acting'.obs, text: 'Актерское мастерство'.obs),
      FilterOptionModel(value: 'dancing'.obs, text: 'Танцы'.obs),
      FilterOptionModel(value: 'singing'.obs, text: 'Пение'.obs),
      FilterOptionModel(value: 'modeling'.obs, text: 'Моделинг'.obs),
    ];

    // Initialize driving license options
    drivingLicenseOptions.value = [
      FilterOptionModel(value: 'yes'.obs, text: 'Есть права'.obs),
      FilterOptionModel(value: 'no'.obs, text: 'Нет прав'.obs),
    ];

    // Initialize vehicle types
    vehicleTypes.value = [
      VehicleTypeModel(name: 'автомобиль'.obs, isSelected: false.obs),
      VehicleTypeModel(name: 'автобус'.obs, isSelected: false.obs),
      VehicleTypeModel(name: 'мотоцикл'.obs, isSelected: false.obs),
      VehicleTypeModel(name: 'мопед'.obs, isSelected: false.obs),
      VehicleTypeModel(name: 'грузовик'.obs, isSelected: false.obs),
      VehicleTypeModel(name: 'самокат'.obs, isSelected: false.obs),
    ];

    // Initialize license categories
    licenseCategories.value = [
      'A1'.obs,
      'C1'.obs,
      'D1E'.obs,
      'D'.obs,
      'A'.obs,
      'C1E'.obs,
      'DE'.obs,
      ''.obs,
      'B1'.obs,
      'C'.obs,
      'CE'.obs,
      'Tm'.obs,
      'B'.obs,
      'D1'.obs,
      'Tb'.obs,
      ''.obs,
      'BE'.obs,
      ''.obs,
      ''.obs,
      ''.obs,
    ];
  }

  void loadSampleData() {
    isLoading.value = true;

    // Sample talent profiles
    talentProfiles.value = [
      TalentProfileModel(
        id: '1'.obs,
        name: 'Пример Примеров'.obs,
        price: 'от 3 000 000 тенге'.obs,
        experience: 'Опыт: 4 года'.obs,
        location: 'Алматы / Киноактёр'.obs,
        rating: '3.4'.obs,
        reviews: '( 11.3K Reviews )'.obs,
        imagePath: ImageConstant.imgImagePlaceholder9.obs,
        isFavorite: false.obs,
        hasPrice: true.obs,
      ),
      TalentProfileModel(
        id: '2'.obs,
        name: 'Пример Примеров'.obs,
        price: 'от 3 000 000 тенге'.obs,
        experience: 'Опыт: 4 года'.obs,
        location: 'Алматы / Киноактёр'.obs,
        rating: '3.4'.obs,
        reviews: '( 11.3K Reviews )'.obs,
        imagePath: ImageConstant.imgImagePlaceholder9.obs,
        isFavorite: false.obs,
        hasPrice: true.obs,
      ),
      TalentProfileModel(
        id: '3'.obs,
        name: 'Пример Примеров'.obs,
        price: 'от 3 000 000 тенге'.obs,
        experience: 'Опыт: 4 года'.obs,
        location: 'Алматы / Киноактёр'.obs,
        rating: '3.4'.obs,
        reviews: '( 11.3K Reviews )'.obs,
        imagePath: ImageConstant.imgImagePlaceholder9.obs,
        isFavorite: false.obs,
        hasPrice: true.obs,
      ),
      TalentProfileModel(
        id: '4'.obs,
        name: 'Пример Примеров'.obs,
        experience: 'Опыт: 4 года'.obs,
        location: 'Алматы / Киноактёр'.obs,
        rating: '3.4'.obs,
        reviews: '( 11.3K Reviews )'.obs,
        imagePath: ImageConstant.imgImagePlaceholder9.obs,
        isFavorite: false.obs,
        hasPrice: false.obs,
      ),
      TalentProfileModel(
        id: '5'.obs,
        name: 'Пример Примеров'.obs,
        price: 'от 3 000 000 тенге'.obs,
        experience: 'Опыт: 4 года'.obs,
        location: 'Алматы / Киноактёр'.obs,
        rating: '3.4'.obs,
        reviews: '( 11.3K Reviews )'.obs,
        imagePath: ImageConstant.imgImagePlaceholder9.obs,
        isFavorite: false.obs,
        hasPrice: true.obs,
      ),
      TalentProfileModel(
        id: '6'.obs,
        name: 'Пример Примеров'.obs,
        price: 'от 3 000 000 тенге'.obs,
        experience: 'Опыт: 4 года'.obs,
        location: 'Алматы / Киноактёр'.obs,
        rating: '3.4'.obs,
        reviews: '( 11.3K Reviews )'.obs,
        imagePath: ImageConstant.imgImagePlaceholder9.obs,
        isFavorite: false.obs,
        hasPrice: true.obs,
      ),
    ];

    isLoading.value = false;
  }

  void toggleFavorite(int index) {
    talentProfiles[index].isFavorite?.value =
        !(talentProfiles[index].isFavorite?.value ?? false);
  }

  void loadMoreProfiles() {
    // Simulate loading more profiles
    isLoading.value = true;

    Future.delayed(Duration(seconds: 1), () {
      isLoading.value = false;
      // Add more profiles logic here
    });
  }

  void toggleAdvancedSearch() {
    isAdvancedSearchExpanded.value = !isAdvancedSearchExpanded.value;
  }

  void updateFilter(String value) {
    advancedCastingFilterModel.value.filterText?.value = value;
  }

  void updateGenderFilter(String? value) {
    advancedCastingFilterModel.value.selectedGender?.value = value ?? '';
  }

  void updateAgeFilter(String? value) {
    advancedCastingFilterModel.value.selectedAge?.value = value ?? '';
  }

  void updateLanguageFilter(String? value) {
    advancedCastingFilterModel.value.selectedLanguage?.value = value ?? '';
  }

  void updateAppearanceFilter(String? value) {
    advancedCastingFilterModel.value.selectedAppearance?.value = value ?? '';
  }

  void updateHeightFilter(String? value) {
    advancedCastingFilterModel.value.selectedHeight?.value = value ?? '';
  }

  void updateWeightFilter(String? value) {
    advancedCastingFilterModel.value.selectedWeight?.value = value ?? '';
  }

  void updateEyeColorFilter(String? value) {
    advancedCastingFilterModel.value.selectedEyeColor?.value = value ?? '';
  }

  void updateHairColorFilter(String? value) {
    advancedCastingFilterModel.value.selectedHairColor?.value = value ?? '';
  }

  void updateClothingSizeFilter(String? value) {
    advancedCastingFilterModel.value.selectedClothingSize?.value = value ?? '';
  }

  void updateShoeSizeFilter(String? value) {
    advancedCastingFilterModel.value.selectedShoeSize?.value = value ?? '';
  }

  void updateBasicSkillsFilter(String? value) {
    advancedCastingFilterModel.value.selectedBasicSkills?.value = value ?? '';
  }

  void updateDrivingLicenseFilter(String? value) {
    advancedCastingFilterModel.value.selectedDrivingLicense?.value =
        value ?? '';
  }

  void toggleVehicleType(int index) {
    vehicleTypes[index].isSelected?.value =
        !(vehicleTypes[index].isSelected?.value ?? false);
  }

  void applyDrivingSkillsFilter() {
    // Apply driving skills filter logic
  }
}
