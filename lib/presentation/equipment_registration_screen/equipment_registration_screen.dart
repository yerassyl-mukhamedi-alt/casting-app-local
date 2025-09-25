import 'package:flutter/material.dart';

import '../../core/app_export.dart';
import '../../widgets/common_bottom_navigation.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_dropdown.dart';
import '../../widgets/custom_image_view.dart';
import '../../widgets/custom_input_field.dart';
import './controller/equipment_registration_controller.dart';

class EquipmentRegistrationScreen extends StatelessWidget {
  EquipmentRegistrationScreen({Key? key}) : super(key: key);

  final EquipmentRegistrationController controller = Get.put(EquipmentRegistrationController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          color: appTheme.blackCustom,
          image: DecorationImage(
            image: AssetImage(ImageConstant.imgGroupGray90007891x391),
            fit: BoxFit.cover,
          
            opacity: 0.3,
          ),
        ),
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildBreadcrumb(),
                    // _buildDebugAutofillButton(), // REMOVED: Debug autofill button
                    SizedBox(height: 16.h),
                    _buildFormContainer(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: CommonBottomNavigation.buildBottomNavigation(selectedIndex: 2),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: EdgeInsets.only(
        left: 16.h,
        right: 16.h,
        top: 64.h,
        bottom: 16.h,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CustomImageView(
            imagePath: ImageConstant.img162x150,
            height: 57.h,
            width: 170.h,
            fit: BoxFit.contain,
          ),
          GestureDetector(
            onTap: () => Get.back(),
            child: Row(
              children: [
                CustomImageView(
                  imagePath: ImageConstant.imgArrowleft,
                  height: 9.h,
                  width: 13.h,
                ),
                SizedBox(width: 8.h),
                Text(
                  'Назад',
                  style: TextStyleHelper.instance.body14SemiBoldMontserrat.copyWith(
                      color: appTheme.whiteCustom, height: 1.29),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBreadcrumb() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.h),
      child: Row(
        children: [
          Text(
            'Добавление услуги',
            style: TextStyleHelper.instance.body12SemiBoldMontserrat
                .copyWith(color: appTheme.whiteCustom),
          ),
          SizedBox(width: 8.h),
          CustomImageView(
            imagePath: ImageConstant.imgArrowleft,
            height: 9.h,
            width: 13.h,
          ),
          SizedBox(width: 8.h),
          Text(
            'Аренда техники',
            style: TextStyleHelper.instance.body12SemiBoldMontserrat
                .copyWith(color: appTheme.whiteCustom),
          ),
        ],
      ),
    );
  }

  Widget _buildFormContainer() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.h, vertical: 32.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildGeneralInfoSection(),
          SizedBox(height: 24.h),
          _buildSocialMediaSection(),
          SizedBox(height: 24.h),
          _buildEquipmentInfoSection(),
          SizedBox(height: 16.h),
          _buildValidationMessage(),
          SizedBox(height: 32.h),
          _buildSubmitButton(),
          SizedBox(height: 100.h),
        ],
      ),
    );
  }

  Widget _buildGeneralInfoSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'Общая информация',
              style: TextStyleHelper.instance.title20SemiBoldMontserrat,
            ),
            Text(
              '*',
              style: TextStyleHelper.instance.title20SemiBoldMontserrat
                  .copyWith(color: appTheme.colorFFFF52),
            ),
          ],
        ),
        SizedBox(height: 16.h),
        // Subcategory dropdown
        Obx(() {
          if (controller.isLoadingCategoryData.value) {
            return Container(
              height: 37.h,
              child: Center(
                child: CircularProgressIndicator(
                  color: appTheme.colorFFF78D,
                ),
              ),
            );
          } else if (controller.subcategories.isEmpty) {
            return Container(
              height: 37.h,
              padding: EdgeInsets.symmetric(horizontal: 12.h),
              decoration: BoxDecoration(
                color: appTheme.colorFFE5E5,
                borderRadius: BorderRadius.circular(10.h),
              ),
              child: Center(
                child: Text(
                  'Нет доступных подкатегорий',
                  style: TextStyleHelper.instance.body14Medium.copyWith(
                    color: appTheme.colorFF8080,
                  ),
                ),
              ),
            );
          } else {
            return CustomDropdown<String>(
              items: controller.subcategories
                  .map((subcat) => CustomDropdownItem<String>(
                        value: subcat['id'] as String,
                        text: subcat['name'] as String,
                      ))
                  .toList(),
              hint: 'Подкатегория*',
              height: 37.h,
              selectedValue: controller.selectedSubcategoryId.value,
              onChanged: controller.onSubcategoryChanged,
            );
          }
        }),
        SizedBox(height: 12.h),
        // Service group dropdown
        Obx(() {
          if (controller.serviceGroups.isEmpty) {
            return SizedBox.shrink();
          } else {
            return Column(
              children: [
                CustomDropdown<String>(
                  items: controller.serviceGroups
                      .map((group) => CustomDropdownItem<String>(
                            value: group['id'] as String,
                            text: group['name'] as String,
                          ))
                      .toList(),
                  hint: 'Группа услуг*',
                  height: 37.h,
                  selectedValue: controller.selectedServiceGroupId.value,
                  onChanged: (value) => controller.selectedServiceGroupId.value = value,
                ),
                SizedBox(height: 12.h),
              ],
            );
          }
        }),
        CustomInputField(
          controller: controller.companyNameController,
          placeholder: 'Имя/название компании',
          height: 37.h,
          onChanged: (value) => controller.onCompanyNameChanged(value),
        ),
        SizedBox(height: 12.h),
        CustomInputField(
          controller: controller.phoneController,
          placeholder: 'Номер телефона',
          height: 37.h,
          onChanged: (value) => controller.onPhoneChanged(value),
        ),
        SizedBox(height: 12.h),
        CustomInputField(
          controller: controller.emailController,
          placeholder: 'Электронная почта',
          height: 37.h,
          onChanged: (value) => controller.onEmailChanged(value),
        ),
        SizedBox(height: 12.h),
        // City dropdown
        Obx(() => controller.isLoadingCities.value
            ? Container(
                height: 37.h,
                child: Center(
                  child: CircularProgressIndicator(
                    color: appTheme.colorFFF78D,
                  ),
                ),
              )
            : controller.cities.isEmpty
                ? Container(
                    height: 37.h,
                    padding: EdgeInsets.symmetric(horizontal: 12.h),
                    decoration: BoxDecoration(
                      color: appTheme.colorFFE5E5,
                      borderRadius: BorderRadius.circular(10.h),
                    ),
                    child: Center(
                      child: Text(
                        'Города не найдены',
                        style: TextStyleHelper.instance.body14Medium.copyWith(
                          color: appTheme.colorFF8080,
                        ),
                      ),
                    ),
                  )
                : CustomDropdown<String>(
                    items: controller.cities
                        .map((city) => CustomDropdownItem<String>(
                              value: city['id'] as String,
                              text: city['name'] as String,
                            ))
                        .toList(),
                    hint: 'Город/район*',
                    height: 37.h,
                    selectedValue: controller.selectedCityId.value.isNotEmpty 
                        ? controller.selectedCityId.value 
                        : null,
                    onChanged: (cityId) {
                      if (cityId != null) {
                        final city = controller.cities.firstWhere(
                          (c) => c['id'] == cityId,
                          orElse: () => {'name': ''},
                        );
                        controller.selectCity(cityId, city['name'] as String);
                      }
                    },
                  )),
      ],
    );
  }

  Widget _buildSocialMediaSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Социальные сети',
          style: TextStyleHelper.instance.title20SemiBoldMontserrat,
        ),
        SizedBox(height: 16.h),
        CustomInputField(
          controller: controller.instagramController,
          placeholder: 'instagram',
          height: 37.h,
          onChanged: (value) => controller.onInstagramChanged(value),
        ),
        SizedBox(height: 12.h),
        CustomInputField(
          controller: controller.tiktokController,
          placeholder: 'tiktok',
          height: 37.h,
          onChanged: (value) => controller.onTiktokChanged(value),
        ),
      ],
    );
  }

  Widget _buildEquipmentInfoSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'Информация о технике',
              style: TextStyleHelper.instance.title20SemiBoldMontserrat,
            ),
            Text(
              '*',
              style: TextStyleHelper.instance.title20SemiBoldMontserrat
                  .copyWith(color: appTheme.colorFFFF52),
            ),
          ],
        ),
        SizedBox(height: 16.h),
        Obx(() {
          if (controller.categoryOptions.isEmpty) {
            return Container(
              height: 37.h,
              padding: EdgeInsets.symmetric(horizontal: 12.h),
              decoration: BoxDecoration(
                color: appTheme.colorFFE5E5,
                borderRadius: BorderRadius.circular(10.h),
              ),
              child: Center(
                child: Text(
                  'Нет доступных категорий',
                  style: TextStyleHelper.instance.body14Medium.copyWith(
                    color: appTheme.colorFF8080,
                  ),
                ),
              ),
            );
          } else {
            return CustomDropdown<String>(
              items: controller.categoryOptions,
              selectedValue: controller.selectedCategory.value.isEmpty ? null : controller.selectedCategory.value,
              hint: 'Категория',
              height: 37.h,
              onChanged: (value) => controller.onCategoryChanged(value),
            );
          }
        }),
        SizedBox(height: 12.h),
        CustomInputField(
          controller: controller.equipmentNameController,
          placeholder: 'Название оборудования',
          height: 37.h,
          onChanged: (value) => controller.onEquipmentNameChanged(value),
        ),
        SizedBox(height: 12.h),
        CustomInputField(
          controller: controller.shortDescriptionController,
          placeholder: 'Краткое описание',
          height: 37.h,
          onChanged: (value) => controller.onShortDescriptionChanged(value),
        ),
        SizedBox(height: 12.h),
        CustomInputField(
          controller: controller.technicalSpecsController,
          placeholder: 'Технические характеристики/комплектация',
          height: 37.h,
          onChanged: (value) => controller.onTechnicalSpecsChanged(value),
        ),
        SizedBox(height: 12.h),
        CustomInputField(
          controller: controller.costPerShiftController,
          placeholder: 'Стоимость (смена)',
          height: 37.h,
          onChanged: (value) => controller.onCostPerShiftChanged(value),
        ),
        SizedBox(height: 12.h),
        CustomInputField(
          inputType: CustomInputType.file,
          placeholder: 'Фото оборудования',
          height: 37.h,
          onFileSelected: (files) => controller.onEquipmentPhotoSelected(files),
        ),
      ],
    );
  }

  Widget _buildValidationMessage() {
    return Text(
      'Проверьте, всё ли заполнено правильно, и нажмите «Отправить» ниже.',
      style: TextStyleHelper.instance.label9MediumMontserrat,
    );
  }

  Widget _buildSubmitButton() {
    return Center(
      child: CustomButton(
        variant: CustomButtonVariant.textOnly,
        text: 'Отправить',
        height: 55.h,
        width: 172.h,
        backgroundColor: appTheme.colorFFF78D,
        textColor: appTheme.whiteCustom,
        borderRadius: 27.h,
        fontSize: 14.fSize,
        fontWeight: FontWeight.w500,
        onPressed: () => controller.onSubmitPressed(),
      ),
    );
  }

}
