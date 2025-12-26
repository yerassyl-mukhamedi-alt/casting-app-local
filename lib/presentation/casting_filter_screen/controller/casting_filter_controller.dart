import 'package:flutter/material.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_dropdown.dart';
import '../models/casting_filter_model.dart';
import '../models/talent_card_model.dart';

class CastingFilterController extends GetxController {
  final castingFilterModel = CastingFilterModel().obs;
  final talentCards = <TalentCardModel>[].obs;

  late TextEditingController filterController;

  // Filter visibility states
  RxBool isFilterVisible = true.obs;
  RxBool isAdvancedSearchVisible = false.obs;

  // Selected filter values
  Rx<String?> selectedGender = Rx<String?>(null);
  Rx<String?> selectedAge = Rx<String?>(null);
  Rx<String?> selectedLanguage = Rx<String?>(null);
  Rx<String?> selectedAppearanceType = Rx<String?>(null);
  Rx<String?> selectedHeight = Rx<String?>(null);
  Rx<String?> selectedWeight = Rx<String?>(null);
  Rx<String?> selectedEyeColor = Rx<String?>(null);
  Rx<String?> selectedHairColor = Rx<String?>(null);
  Rx<String?> selectedClothingSize = Rx<String?>(null);
  Rx<String?> selectedShoeSize = Rx<String?>(null);
  Rx<String?> selectedMainSkills = Rx<String?>(null);
  Rx<String?> selectedDrivingSkills = Rx<String?>(null);

  // Dropdown options
  List<CustomDropdownItem<String>> genderOptions = [
    CustomDropdownItem(value: 'male', text: 'Мужской'),
    CustomDropdownItem(value: 'female', text: 'Женский'),
  ];

  List<CustomDropdownItem<String>> ageOptions = [
    CustomDropdownItem(value: '18-25', text: '18-25'),
    CustomDropdownItem(value: '26-35', text: '26-35'),
    CustomDropdownItem(value: '36-45', text: '36-45'),
    CustomDropdownItem(value: '46+', text: '46+'),
  ];

  List<CustomDropdownItem<String>> languageOptions = [
    CustomDropdownItem(value: 'uzbek', text: 'Узбекский'),
    CustomDropdownItem(value: 'russian', text: 'Русский'),
    CustomDropdownItem(value: 'english', text: 'Английский'),
    CustomDropdownItem(value: 'korean', text: 'Корейский'),
  ];

  List<CustomDropdownItem<String>> appearanceTypeOptions = [
    CustomDropdownItem(value: 'european', text: 'Европейский'),
    CustomDropdownItem(value: 'asian', text: 'Азиатский'),
    CustomDropdownItem(value: 'mixed', text: 'Смешанный'),
  ];

  List<CustomDropdownItem<String>> heightOptions = [
    CustomDropdownItem(value: '150-160', text: '150-160 см'),
    CustomDropdownItem(value: '160-170', text: '160-170 см'),
    CustomDropdownItem(value: '170-180', text: '170-180 см'),
    CustomDropdownItem(value: '180+', text: '180+ см'),
  ];

  List<CustomDropdownItem<String>> weightOptions = [
    CustomDropdownItem(value: '40-50', text: '40-50 кг'),
    CustomDropdownItem(value: '50-60', text: '50-60 кг'),
    CustomDropdownItem(value: '60-70', text: '60-70 кг'),
    CustomDropdownItem(value: '70+', text: '70+ кг'),
  ];

  List<CustomDropdownItem<String>> eyeColorOptions = [
    CustomDropdownItem(value: 'brown', text: 'Карие'),
    CustomDropdownItem(value: 'blue', text: 'Голубые'),
    CustomDropdownItem(value: 'green', text: 'Зеленые'),
    CustomDropdownItem(value: 'gray', text: 'Серые'),
  ];

  List<CustomDropdownItem<String>> hairColorOptions = [
    CustomDropdownItem(value: 'black', text: 'Черные'),
    CustomDropdownItem(value: 'brown', text: 'Каштановые'),
    CustomDropdownItem(value: 'blonde', text: 'Блондин'),
    CustomDropdownItem(value: 'red', text: 'Рыжие'),
  ];

  List<CustomDropdownItem<String>> clothingSizeOptions = [
    CustomDropdownItem(value: 'xs', text: 'XS'),
    CustomDropdownItem(value: 's', text: 'S'),
    CustomDropdownItem(value: 'm', text: 'M'),
    CustomDropdownItem(value: 'l', text: 'L'),
    CustomDropdownItem(value: 'xl', text: 'XL'),
  ];

  List<CustomDropdownItem<String>> shoeSizeOptions = [
    CustomDropdownItem(value: '35-37', text: '35-37'),
    CustomDropdownItem(value: '38-40', text: '38-40'),
    CustomDropdownItem(value: '41-43', text: '41-43'),
    CustomDropdownItem(value: '44+', text: '44+'),
  ];

  List<CustomDropdownItem<String>> mainSkillsOptions = [
    CustomDropdownItem(value: 'acting', text: 'Актерское мастерство'),
    CustomDropdownItem(value: 'dancing', text: 'Танцы'),
    CustomDropdownItem(value: 'singing', text: 'Пение'),
    CustomDropdownItem(value: 'modeling', text: 'Моделинг'),
  ];

  List<CustomDropdownItem<String>> drivingSkillsOptions = [
    CustomDropdownItem(value: 'car', text: 'Автомобиль'),
    CustomDropdownItem(value: 'motorcycle', text: 'Мотоцикл'),
    CustomDropdownItem(value: 'truck', text: 'Грузовик'),
    CustomDropdownItem(value: 'none', text: 'Нет прав'),
  ];

  @override
  void onInit() {
    super.onInit();
    filterController = TextEditingController();
    initializeTalentCards();
  }

  @override
  void onClose() {
    filterController.dispose();
    super.onClose();
  }

  void initializeTalentCards() {
    talentCards.value = [
      TalentCardModel(
          id: '1'.obs,
          name: 'Пример Примеров'.obs,
          price: 'от 3 000 000 тенге'.obs,
          experience: 'Опыт: 4 года'.obs,
          location: 'Алматы / Киноактёр'.obs,
          rating: '3.4'.obs,
          reviews: '( 11.3K Reviews )'.obs,
          image: ImageConstant.imgImagePlaceholder9.obs,
          isFavorite: false.obs,
          showPrice: true.obs),
      TalentCardModel(
          id: '2'.obs,
          name: 'Пример Примеров'.obs,
          price: 'от 3 000 000 тенге'.obs,
          experience: 'Опыт: 4 года'.obs,
          location: 'Алматы / Киноактёр'.obs,
          rating: '3.4'.obs,
          reviews: '( 11.3K Reviews )'.obs,
          image: ImageConstant.imgImagePlaceholder9.obs,
          isFavorite: false.obs,
          showPrice: true.obs),
      TalentCardModel(
          id: '3'.obs,
          name: 'Пример Примеров'.obs,
          price: 'от 3 000 000 тенге'.obs,
          experience: 'Опыт: 4 года'.obs,
          location: 'Алматы / Киноактёр'.obs,
          rating: '3.4'.obs,
          reviews: '( 11.3K Reviews )'.obs,
          image: ImageConstant.imgImagePlaceholder9.obs,
          isFavorite: false.obs,
          showPrice: true.obs),
      TalentCardModel(
          id: '4'.obs,
          name: 'Пример Примеров'.obs,
          price: null,
          experience: 'Опыт: 4 года'.obs,
          location: 'Алматы / Киноактёр'.obs,
          rating: '3.4'.obs,
          reviews: '( 11.3K Reviews )'.obs,
          image: ImageConstant.imgImagePlaceholder9.obs,
          isFavorite: false.obs,
          showPrice: false.obs),
      TalentCardModel(
          id: '5'.obs,
          name: 'Пример Примеров'.obs,
          price: 'от 3 000 000 тенге'.obs,
          experience: 'Опыт: 4 года'.obs,
          location: 'Алматы / Киноактёр'.obs,
          rating: '3.4'.obs,
          reviews: '( 11.3K Reviews )'.obs,
          image: ImageConstant.imgImagePlaceholder9.obs,
          isFavorite: false.obs,
          showPrice: true.obs),
      TalentCardModel(
          id: '6'.obs,
          name: 'Пример Примеров'.obs,
          price: 'от 3 000 000 тенге'.obs,
          experience: 'Опыт: 4 года'.obs,
          location: 'Алматы / Киноактёр'.obs,
          rating: '3.4'.obs,
          reviews: '( 11.3K Reviews )'.obs,
          image: ImageConstant.imgImagePlaceholder9.obs,
          isFavorite: false.obs,
          showPrice: true.obs),
      TalentCardModel(
          id: '7'.obs,
          name: 'Пример Примеров'.obs,
          price: 'от 3 000 000 тенге'.obs,
          experience: 'Опыт: 4 года'.obs,
          location: 'Алматы / Киноактёр'.obs,
          rating: '3.4'.obs,
          reviews: '( 11.3K Reviews )'.obs,
          image: ImageConstant.imgImagePlaceholder9.obs,
          isFavorite: false.obs,
          showPrice: true.obs),
      TalentCardModel(
          id: '8'.obs,
          name: 'Пример Примеров'.obs,
          price: 'от 3 000 000 тенге'.obs,
          experience: 'Опыт: 4 года'.obs,
          location: 'Алматы / Киноактёр'.obs,
          rating: '3.4'.obs,
          reviews: '( 11.3K Reviews )'.obs,
          image: ImageConstant.imgImagePlaceholder9.obs,
          isFavorite: false.obs,
          showPrice: true.obs),
    ];
  }

  void toggleFavorite(int index) {
    if (index >= 0 && index < talentCards.length) {
      talentCards[index].isFavorite!.value =
          !(talentCards[index].isFavorite!.value ?? false);
    }
  }

  void toggleAdvancedSearch() {
    isAdvancedSearchVisible.value = !isAdvancedSearchVisible.value;
  }

  void applyFilters() {
    // Apply filtering logic here
    print('Applying filters...');

    // For now, just close the filter panel
    isFilterVisible.value = false;
  }

  void showFilterPanel() {
    isFilterVisible.value = true;
  }

  void hideFilterPanel() {
    isFilterVisible.value = false;
  }
}
