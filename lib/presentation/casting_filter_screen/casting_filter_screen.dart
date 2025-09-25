import 'package:flutter/material.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_dropdown.dart';
import '../../widgets/custom_image_view.dart';
import '../../widgets/custom_input_field.dart';
import './controller/casting_filter_controller.dart';
import './widgets/talent_card_widget.dart';

class CastingFilterScreen extends GetWidget<CastingFilterController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appTheme.blackCustom,
      body: Stack(
        children: [
          // Background Image
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                color: appTheme.blackCustom,
                image: DecorationImage(
                  image: AssetImage(ImageConstant.imgGroupGray90007891x391),
                  fit: BoxFit.cover,
                
            opacity: 0.3,
          ),
              ),
            ),
          ),

          // Main Content
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Logo
                Padding(
                  padding: EdgeInsets.only(top: 53.h, left: 15.h),
                  child: CustomImageView(
                    imagePath: ImageConstant.img161x155,
                    height: 61.h,
                    width: 155.h,
                  ),
                ),

                // Talent Cards Grid
                Padding(
                  padding: EdgeInsets.only(top: 125.h, left: 10.h, right: 10.h),
                  child: Column(
                    children: [
                      // First Row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          TalentCardWidget(
                            talentModel: controller.talentCards[0],
                            onFavoriteTap: () => controller.toggleFavorite(0),
                          ),
                          TalentCardWidget(
                            talentModel: controller.talentCards[1],
                            onFavoriteTap: () => controller.toggleFavorite(1),
                          ),
                        ],
                      ),

                      SizedBox(height: 7.h),

                      // Second Row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          TalentCardWidget(
                            talentModel: controller.talentCards[2],
                            onFavoriteTap: () => controller.toggleFavorite(2),
                          ),
                          TalentCardWidget(
                            talentModel: controller.talentCards[3],
                            onFavoriteTap: () => controller.toggleFavorite(3),
                          ),
                        ],
                      ),

                      SizedBox(height: 7.h),

                      // Third Row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          TalentCardWidget(
                            talentModel: controller.talentCards[4],
                            onFavoriteTap: () => controller.toggleFavorite(4),
                          ),
                          TalentCardWidget(
                            talentModel: controller.talentCards[5],
                            onFavoriteTap: () => controller.toggleFavorite(5),
                          ),
                        ],
                      ),

                      SizedBox(height: 7.h),

                      // Fourth Row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          TalentCardWidget(
                            talentModel: controller.talentCards[6],
                            onFavoriteTap: () => controller.toggleFavorite(6),
                          ),
                          TalentCardWidget(
                            talentModel: controller.talentCards[7],
                            onFavoriteTap: () => controller.toggleFavorite(7),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Filter Panel Overlay
          Obx(
            () => controller.isFilterVisible.value
                ? Container(
                    color: appTheme.blackCustom.withAlpha(128),
                    child: Center(
                      child: Container(
                        margin: EdgeInsets.symmetric(horizontal: 20.h),
                        decoration: BoxDecoration(
                          color: appTheme.whiteCustom,
                          border: Border.all(color: appTheme.colorFF8080),
                          borderRadius: BorderRadius.circular(8.h),
                        ),
                        width: 373.h,
                        height: 997.h,
                        child: Column(
                          children: [
                            // Filter Header
                            Padding(
                              padding: EdgeInsets.all(15.h),
                              child: CustomInputField(
                                placeholder: 'Фильтр',
                                height: 40.h,
                                controller: controller.filterController,
                                borderColor: appTheme.colorFF8080,
                              ),
                            ),

                            // Filter Form
                            Expanded(
                              child: SingleChildScrollView(
                                padding: EdgeInsets.symmetric(horizontal: 15.h),
                                child: Column(
                                  children: [
                                    // Gender Filter
                                    _buildFilterSection(
                                      'Пол',
                                      CustomDropdown<String>(
                                        items: controller.genderOptions,
                                        selectedValue:
                                            controller.selectedGender.value,
                                        onChanged: (value) => controller
                                            .selectedGender.value = value,
                                        hint: 'Выбрать',
                                        height: 33.h,
                                      ),
                                    ),

                                    // Age Filter
                                    _buildFilterSection(
                                      'Возраст',
                                      CustomDropdown<String>(
                                        items: controller.ageOptions,
                                        selectedValue:
                                            controller.selectedAge.value,
                                        onChanged: (value) => controller
                                            .selectedAge.value = value,
                                        hint: 'Выбрать',
                                        height: 33.h,
                                      ),
                                    ),

                                    // Languages Filter
                                    _buildFilterSection(
                                      'Языки',
                                      CustomDropdown<String>(
                                        items: controller.languageOptions,
                                        selectedValue:
                                            controller.selectedLanguage.value,
                                        onChanged: (value) => controller
                                            .selectedLanguage.value = value,
                                        hint: 'Выбрать',
                                        height: 33.h,
                                      ),
                                    ),

                                    // Advanced Search Toggle
                                    GestureDetector(
                                      onTap: () =>
                                          controller.toggleAdvancedSearch(),
                                      child: Container(
                                        padding: EdgeInsets.symmetric(
                                            vertical: 17.h),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              'Расширенный поиск',
                                              style: TextStyleHelper
                                                  .instance.title16Medium,
                                            ),
                                            Obx(() => Transform.rotate(
                                                  angle: controller
                                                          .isAdvancedSearchVisible
                                                          .value
                                                      ? 3.14159
                                                      : 0,
                                                  child: CustomImageView(
                                                    imagePath: ImageConstant
                                                        .imgArrowdown,
                                                    height: 8.h,
                                                    width: 16.h,
                                                  ),
                                                )),
                                          ],
                                        ),
                                      ),
                                    ),

                                    // Advanced Search Section
                                    Obx(
                                      () => controller
                                              .isAdvancedSearchVisible.value
                                          ? Column(
                                              children: [
                                                // Appearance Type
                                                _buildFilterSection(
                                                  'Тип внешности',
                                                  CustomDropdown<String>(
                                                    items: controller
                                                        .appearanceTypeOptions,
                                                    selectedValue: controller
                                                        .selectedAppearanceType
                                                        .value,
                                                    onChanged: (value) =>
                                                        controller
                                                            .selectedAppearanceType
                                                            .value = value,
                                                    hint: 'Выбрать',
                                                    height: 33.h,
                                                  ),
                                                ),

                                                // Height
                                                _buildFilterSection(
                                                  'Рост',
                                                  CustomDropdown<String>(
                                                    items: controller
                                                        .heightOptions,
                                                    selectedValue: controller
                                                        .selectedHeight.value,
                                                    onChanged: (value) =>
                                                        controller
                                                            .selectedHeight
                                                            .value = value,
                                                    hint: 'Выбрать',
                                                    height: 33.h,
                                                  ),
                                                ),

                                                // Weight
                                                _buildFilterSection(
                                                  'вес',
                                                  CustomDropdown<String>(
                                                    items: controller
                                                        .weightOptions,
                                                    selectedValue: controller
                                                        .selectedWeight.value,
                                                    onChanged: (value) =>
                                                        controller
                                                            .selectedWeight
                                                            .value = value,
                                                    hint: 'Выбрать',
                                                    height: 33.h,
                                                  ),
                                                ),

                                                // Eye Color
                                                _buildFilterSection(
                                                  'Цвет глаз',
                                                  CustomDropdown<String>(
                                                    items: controller
                                                        .eyeColorOptions,
                                                    selectedValue: controller
                                                        .selectedEyeColor.value,
                                                    onChanged: (value) =>
                                                        controller
                                                            .selectedEyeColor
                                                            .value = value,
                                                    hint: 'Выбрать',
                                                    height: 33.h,
                                                  ),
                                                ),

                                                // Hair Color
                                                _buildFilterSection(
                                                  'Цвет волос',
                                                  CustomDropdown<String>(
                                                    items: controller
                                                        .hairColorOptions,
                                                    selectedValue: controller
                                                        .selectedHairColor
                                                        .value,
                                                    onChanged: (value) =>
                                                        controller
                                                            .selectedHairColor
                                                            .value = value,
                                                    hint: 'Выбрать',
                                                    height: 33.h,
                                                  ),
                                                ),

                                                // Clothing Size
                                                _buildFilterSection(
                                                  'Размер одежды',
                                                  CustomDropdown<String>(
                                                    items: controller
                                                        .clothingSizeOptions,
                                                    selectedValue: controller
                                                        .selectedClothingSize
                                                        .value,
                                                    onChanged: (value) =>
                                                        controller
                                                            .selectedClothingSize
                                                            .value = value,
                                                    hint: 'Выбрать',
                                                    height: 33.h,
                                                  ),
                                                ),

                                                // Shoe Size
                                                _buildFilterSection(
                                                  'Размер обуви',
                                                  CustomDropdown<String>(
                                                    items: controller
                                                        .shoeSizeOptions,
                                                    selectedValue: controller
                                                        .selectedShoeSize.value,
                                                    onChanged: (value) =>
                                                        controller
                                                            .selectedShoeSize
                                                            .value = value,
                                                    hint: 'Выбрать',
                                                    height: 33.h,
                                                  ),
                                                ),

                                                // Main Skills
                                                _buildFilterSection(
                                                  'Основные навыки',
                                                  CustomDropdown<String>(
                                                    items: controller
                                                        .mainSkillsOptions,
                                                    selectedValue: controller
                                                        .selectedMainSkills
                                                        .value,
                                                    onChanged: (value) =>
                                                        controller
                                                            .selectedMainSkills
                                                            .value = value,
                                                    hint: 'Выбрать',
                                                    height: 33.h,
                                                  ),
                                                ),

                                                // Driving Skills
                                                _buildFilterSection(
                                                  'Навыки вождения',
                                                  CustomDropdown<String>(
                                                    items: controller
                                                        .drivingSkillsOptions,
                                                    selectedValue: controller
                                                        .selectedDrivingSkills
                                                        .value,
                                                    onChanged: (value) =>
                                                        controller
                                                            .selectedDrivingSkills
                                                            .value = value,
                                                    hint: 'Выбрать',
                                                    height: 33.h,
                                                  ),
                                                ),
                                              ],
                                            )
                                          : SizedBox.shrink(),
                                    ),

                                    // Apply Button
                                    Padding(
                                      padding: EdgeInsets.only(
                                          top: 10.h, bottom: 20.h),
                                      child: GestureDetector(
                                        onTap: () => controller.applyFilters(),
                                        child: Container(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 20.h, vertical: 10.h),
                                          child: Text(
                                            'применить',
                                            style: TextStyleHelper
                                                .instance.title16Medium,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  )
                : SizedBox.shrink(),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterSection(String title, Widget dropdown) {
    return Padding(
      padding: EdgeInsets.only(bottom: 17.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyleHelper.instance.title16Medium,
          ),
          SizedBox(height: 2.h),
          dropdown,
        ],
      ),
    );
  }
}
