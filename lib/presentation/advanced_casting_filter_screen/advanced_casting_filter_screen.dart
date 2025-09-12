import 'package:flutter/material.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_dropdown.dart';
import '../../widgets/custom_image_view.dart';
import '../../widgets/custom_input_field.dart';
import './controller/advanced_casting_filter_controller.dart';
import './widgets/talent_profile_card_widget.dart';

class AdvancedCastingFilterScreen
    extends GetWidget<AdvancedCastingFilterController> {
  const AdvancedCastingFilterScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appTheme.blackCustom,
      body: Row(
        children: [
          // Main Content Area
          Expanded(
            child: Padding(
              padding: EdgeInsets.all(16.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Logo
                  Padding(
                    padding: EdgeInsets.only(bottom: 32.h),
                    child: CustomImageView(
                      imagePath: ImageConstant.img161x155,
                      height: 61.h,
                      width: 155.h,
                    ),
                  ),

                  // Talent Grid
                  Expanded(
                    child: Obx(() => GridView.builder(
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            childAspectRatio: 0.75,
                            crossAxisSpacing: 16.h,
                            mainAxisSpacing: 16.h,
                          ),
                          itemCount: controller.talentProfiles.length,
                          itemBuilder: (context, index) {
                            return TalentProfileCardWidget(
                              profile: controller.talentProfiles[index],
                              onTap: () {
                                Get.toNamed(AppRoutes.actorProfileScreen);
                              },
                              onFavoritePressed: () {
                                controller.toggleFavorite(index);
                              },
                            );
                          },
                        )),
                  ),

                  // Show More Button
                  Padding(
                    padding: EdgeInsets.only(top: 16.h),
                    child: Center(
                      child: CustomButton(
                        variant: CustomButtonVariant.textOnly,
                        text: 'Показать больше',
                        textColor: appTheme.whiteCustom,
                        fontSize: 10.fSize,
                        onPressed: () {
                          controller.loadMoreProfiles();
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Filter Sidebar
          Container(
            width: 393.h,
            decoration: BoxDecoration(
              color: appTheme.whiteCustom,
              border: Border(
                left: BorderSide(
                  color: appTheme.colorFF8080,
                  width: 1.h,
                ),
              ),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(8.h),
                bottomLeft: Radius.circular(8.h),
              ),
            ),
            child: SingleChildScrollView(
              padding: EdgeInsets.all(16.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Filter Header
                  CustomInputField(
                    placeholder: 'Фильтр',
                    height: 40.h,
                    controller: controller.filterController,
                    onChanged: (value) {
                      controller.updateFilter(value);
                    },
                  ),

                  SizedBox(height: 24.h),

                  // Gender Filter
                  _buildFilterSection(
                    'Пол',
                    CustomDropdown<String>(
                      items: controller.genderOptions
                          .map((option) => CustomDropdownItem(
                              value: option.value?.value ?? '',
                              text: option.text?.value ?? ''))
                          .toList(),
                      hint: 'Выбрать',
                      height: 33.h,
                      onChanged: (value) {
                        controller.updateGenderFilter(value);
                      },
                    ),
                  ),

                  // Age Filter
                  _buildFilterSection(
                    'Возраст',
                    CustomDropdown<String>(
                      items: controller.ageOptions
                          .map((option) => CustomDropdownItem(
                              value: option.value?.value ?? '',
                              text: option.text?.value ?? ''))
                          .toList(),
                      hint: 'Выбрать',
                      height: 33.h,
                      onChanged: (value) {
                        controller.updateAgeFilter(value);
                      },
                    ),
                  ),

                  // Languages Filter
                  _buildFilterSection(
                    'Языки',
                    CustomDropdown<String>(
                      items: controller.languageOptions
                          .map((option) => CustomDropdownItem(
                              value: option.value?.value ?? '',
                              text: option.text?.value ?? ''))
                          .toList(),
                      hint: 'Выбрать',
                      height: 33.h,
                      onChanged: (value) {
                        controller.updateLanguageFilter(value);
                      },
                    ),
                  ),

                  // Advanced Search Toggle
                  GestureDetector(
                    onTap: () {
                      controller.toggleAdvancedSearch();
                    },
                    child: Container(
                      margin: EdgeInsets.only(bottom: 16.h),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Расширенный поиск',
                            style: TextStyleHelper.instance.title16Medium,
                          ),
                          Obx(() => Transform.rotate(
                                angle: controller.isAdvancedSearchExpanded.value
                                    ? 3.14159
                                    : 0,
                                child: CustomImageView(
                                  imagePath: ImageConstant.imgArrowdown,
                                  height: 16.h,
                                  width: 8.h,
                                ),
                              )),
                        ],
                      ),
                    ),
                  ),

                  // Advanced Search Fields
                  Obx(
                    () => controller.isAdvancedSearchExpanded.value
                        ? Column(
                            children: [
                              // Appearance Type
                              _buildFilterSection(
                                'Тип внешности',
                                CustomDropdown<String>(
                                  items: controller.appearanceOptions
                                      .map((option) => CustomDropdownItem(
                                          value: option.value?.value ?? '',
                                          text: option.text?.value ?? ''))
                                      .toList(),
                                  hint: 'Выбрать',
                                  height: 33.h,
                                  onChanged: (value) {
                                    controller.updateAppearanceFilter(value);
                                  },
                                ),
                              ),

                              // Height Filter
                              _buildFilterSection(
                                'Рост',
                                CustomDropdown<String>(
                                  items: controller.heightOptions
                                      .map((option) => CustomDropdownItem(
                                          value: option.value?.value ?? '',
                                          text: option.text?.value ?? ''))
                                      .toList(),
                                  hint: 'Выбрать',
                                  height: 33.h,
                                  onChanged: (value) {
                                    controller.updateHeightFilter(value);
                                  },
                                ),
                              ),

                              // Weight Filter
                              _buildFilterSection(
                                'вес',
                                CustomDropdown<String>(
                                  items: controller.weightOptions
                                      .map((option) => CustomDropdownItem(
                                          value: option.value?.value ?? '',
                                          text: option.text?.value ?? ''))
                                      .toList(),
                                  hint: 'Выбрать',
                                  height: 33.h,
                                  onChanged: (value) {
                                    controller.updateWeightFilter(value);
                                  },
                                ),
                              ),

                              // Eye Color Filter
                              _buildFilterSection(
                                'Цвет глаз',
                                CustomDropdown<String>(
                                  items: controller.eyeColorOptions
                                      .map((option) => CustomDropdownItem(
                                          value: option.value?.value ?? '',
                                          text: option.text?.value ?? ''))
                                      .toList(),
                                  hint: 'Выбрать',
                                  height: 33.h,
                                  onChanged: (value) {
                                    controller.updateEyeColorFilter(value);
                                  },
                                ),
                              ),

                              // Hair Color Filter
                              _buildFilterSection(
                                'Цвет волос',
                                CustomDropdown<String>(
                                  items: controller.hairColorOptions
                                      .map((option) => CustomDropdownItem(
                                          value: option.value?.value ?? '',
                                          text: option.text?.value ?? ''))
                                      .toList(),
                                  hint: 'Выбрать',
                                  height: 33.h,
                                  onChanged: (value) {
                                    controller.updateHairColorFilter(value);
                                  },
                                ),
                              ),

                              // Clothing Size Filter
                              _buildFilterSection(
                                'Размер одежды',
                                CustomDropdown<String>(
                                  items: controller.clothingSizeOptions
                                      .map((option) => CustomDropdownItem(
                                          value: option.value?.value ?? '',
                                          text: option.text?.value ?? ''))
                                      .toList(),
                                  hint: 'Выбрать',
                                  height: 33.h,
                                  onChanged: (value) {
                                    controller.updateClothingSizeFilter(value);
                                  },
                                ),
                              ),

                              // Shoe Size Filter
                              _buildFilterSection(
                                'Размер обуви',
                                CustomDropdown<String>(
                                  items: controller.shoeSizeOptions
                                      .map((option) => CustomDropdownItem(
                                          value: option.value?.value ?? '',
                                          text: option.text?.value ?? ''))
                                      .toList(),
                                  hint: 'Выбрать',
                                  height: 33.h,
                                  onChanged: (value) {
                                    controller.updateShoeSizeFilter(value);
                                  },
                                ),
                              ),

                              // Basic Skills Filter
                              _buildFilterSection(
                                'Основные навыки',
                                CustomDropdown<String>(
                                  items: controller.basicSkillsOptions
                                      .map((option) => CustomDropdownItem(
                                          value: option.value?.value ?? '',
                                          text: option.text?.value ?? ''))
                                      .toList(),
                                  hint: 'Выбрать',
                                  height: 33.h,
                                  onChanged: (value) {
                                    controller.updateBasicSkillsFilter(value);
                                  },
                                ),
                              ),

                              // Driving Skills Section
                              _buildDrivingSkillsSection(),
                            ],
                          )
                        : SizedBox.shrink(),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterSection(String title, Widget dropdown) {
    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyleHelper.instance.title16Medium,
          ),
          SizedBox(height: 8.h),
          dropdown,
        ],
      ),
    );
  }

  Widget _buildDrivingSkillsSection() {
    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Навыки вождения',
            style: TextStyleHelper.instance.title16Medium,
          ),
          SizedBox(height: 8.h),
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: appTheme.colorFF8080),
              borderRadius: BorderRadius.circular(8.h),
              color: appTheme.whiteCustom,
            ),
            padding: EdgeInsets.all(16.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Driving License Dropdown
                CustomDropdown<String>(
                  items: controller.drivingLicenseOptions
                      .map((option) => CustomDropdownItem(
                          value: option.value?.value ?? '',
                          text: option.text?.value ?? ''))
                      .toList(),
                  hint: 'Выбрать',
                  height: 33.h,
                  onChanged: (value) {
                    controller.updateDrivingLicenseFilter(value);
                  },
                ),

                SizedBox(height: 16.h),

                // Vehicle Types
                Text(
                  'Виды транспортных средств',
                  style: TextStyleHelper.instance.body14SemiBold,
                ),
                SizedBox(height: 8.h),
                GridView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 5,
                    crossAxisSpacing: 8.h,
                    mainAxisSpacing: 8.h,
                  ),
                  itemCount: controller.vehicleTypes.length,
                  itemBuilder: (context, index) {
                    return Row(
                      children: [
                        Obx(() => CustomInputField(
                              inputType: CustomInputType.checkbox,
                              width: 13.h,
                              height: 13.h,
                              checkboxValue: controller
                                      .vehicleTypes[index].isSelected?.value ??
                                  false,
                              onCheckboxChanged: (value) {
                                controller.toggleVehicleType(index);
                              },
                            )),
                        SizedBox(width: 8.h),
                        Expanded(
                          child: Text(
                            controller.vehicleTypes[index].name?.value ?? '',
                            style: TextStyleHelper.instance.body14,
                          ),
                        ),
                      ],
                    );
                  },
                ),

                SizedBox(height: 16.h),

                // License Categories
                Text(
                  'Категория водительских прав',
                  style: TextStyleHelper.instance.body14SemiBold,
                ),
                SizedBox(height: 8.h),
                GridView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    childAspectRatio: 2,
                    crossAxisSpacing: 8.h,
                    mainAxisSpacing: 8.h,
                  ),
                  itemCount: controller.licenseCategories.length,
                  itemBuilder: (context, index) {
                    return Text(
                      controller.licenseCategories[index].value ?? '',
                      style: TextStyleHelper.instance.body14,
                    );
                  },
                ),

                SizedBox(height: 16.h),

                // Transmission Type
                Text(
                  'Коробка передач',
                  style: TextStyleHelper.instance.body14SemiBold,
                ),
                SizedBox(height: 8.h),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'автомат и механика',
                      style: TextStyleHelper.instance.body14,
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      'только автомат',
                      style: TextStyleHelper.instance.body14,
                    ),
                  ],
                ),

                SizedBox(height: 16.h),

                // Done Button
                Align(
                  alignment: Alignment.centerRight,
                  child: CustomButton(
                    variant: CustomButtonVariant.textOnly,
                    text: 'Готово',
                    textColor: appTheme.colorFF8080,
                    fontSize: 14.fSize,
                    onPressed: () {
                      controller.applyDrivingSkillsFilter();
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
