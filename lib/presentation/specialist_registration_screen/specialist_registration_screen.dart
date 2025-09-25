import 'package:flutter/material.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_dropdown.dart';
import '../../widgets/custom_image_view.dart';
import '../../widgets/custom_input_field.dart';
import '../../widgets/custom_text_area.dart';
import '../../widgets/common_bottom_navigation.dart';
import './controller/specialist_registration_controller.dart';

class SpecialistRegistrationScreen extends StatelessWidget {
  SpecialistRegistrationScreen({Key? key}) : super(key: key);

  final SpecialistRegistrationController controller = Get.put(SpecialistRegistrationController());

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
            // Header
            Padding(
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
            ),
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildBreadcrumbNavigation(),
                        SizedBox(height: 32.h),
                        // _buildDebugAutofillButton(), // REMOVED: Debug autofill button
                        // SizedBox(height: 16.h),
                        _buildGeneralInformationSection(),
                        SizedBox(height: 24.h),
                        _buildContactInformationSection(),
                        SizedBox(height: 24.h),
                        _buildSocialMediaSection(),
                        SizedBox(height: 24.h),
                        _buildLanguageSkillsSection(),
                        SizedBox(height: 24.h),
                        _buildProfileSection(),
                        SizedBox(height: 24.h),
                        _buildAboutSection(),
                        SizedBox(height: 24.h),
                        _buildValidationNotice(),
                        SizedBox(height: 24.h),
                        _buildSubmitButton(),
                        SizedBox(height: 100.h),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      bottomNavigationBar: CommonBottomNavigation.buildBottomNavigation(selectedIndex: 2),
    );
  }

  Widget _buildBreadcrumbNavigation() {
    return Row(
      children: [
        Text(
          'Добавление услуги',
          style: TextStyleHelper.instance.body12SemiBold,
        ),
        SizedBox(width: 8.h),
        CustomImageView(
          imagePath: ImageConstant.imgArrowleft,
          height: 9.h,
          width: 13.h,
        ),
        SizedBox(width: 8.h),
        Text(
          'Специалисты',
          style: TextStyleHelper.instance.body12SemiBold,
        ),
      ],
    );
  }


  Widget _buildGeneralInformationSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Общая информация*',
          style: TextStyleHelper.instance.title20SemiBold,
        ),
        SizedBox(height: 16.h),
        // Subcategory dropdown
        Obx(() => controller.isLoadingCategoryData.value
            ? Container(
                height: 37.h,
                child: Center(
                  child: CircularProgressIndicator(
                    color: appTheme.colorFFF78D,
                  ),
                ),
              )
            : controller.subcategories.isEmpty
                ? Container(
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
                  )
                : CustomDropdown<String>(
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
                  )),
        SizedBox(height: 12.h),
        // Service group dropdown
        Obx(() => controller.serviceGroups.isEmpty
            ? SizedBox.shrink()
            : Column(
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
              )),
        CustomInputField(
          placeholder: 'Имя',
          height: 37.h,
          controller: controller.firstNameController,
          isRequired: true,
        ),
        SizedBox(height: 12.h),
        CustomInputField(
          placeholder: 'Фамилия',
          height: 37.h,
          controller: controller.lastNameController,
          isRequired: true,
        ),
        SizedBox(height: 12.h),
        CustomInputField(
          placeholder: 'Отчество',
          height: 37.h,
          controller: controller.patronymicController,
        ),
        SizedBox(height: 12.h),
        CustomInputField(
          placeholder: 'Пол',
          height: 37.h,
          controller: controller.genderController,
          isRequired: true,
        ),
        SizedBox(height: 12.h),
        CustomInputField(
          placeholder: 'Дата рождения (пример-03.04.2004)',
          height: 37.h,
          controller: controller.birthDateController,
          isRequired: true,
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
                    hint: 'Город/область*',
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

  Widget _buildContactInformationSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Контактные данные*',
          style: TextStyleHelper.instance.title20SemiBold,
        ),
        SizedBox(height: 16.h),
        CustomInputField(
          placeholder: 'Номер телефона',
          height: 37.h,
          controller: controller.phoneController,
          isRequired: true,
        ),
        SizedBox(height: 12.h),
        CustomInputField(
          placeholder: 'Электронная почта',
          height: 37.h,
          controller: controller.emailController,
          isRequired: true,
        ),
      ],
    );
  }

  Widget _buildSocialMediaSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Социальные сети',
          style: TextStyleHelper.instance.title20SemiBold,
        ),
        SizedBox(height: 16.h),
        CustomInputField(
          placeholder: 'instagram',
          height: 37.h,
          controller: controller.instagramController,
        ),
        SizedBox(height: 12.h),
        CustomInputField(
          placeholder: 'tiktok',
          height: 37.h,
          controller: controller.tiktokController,
        ),
      ],
    );
  }

  Widget _buildLanguageSkillsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Знание языков*',
          style: TextStyleHelper.instance.title20SemiBold,
        ),
        SizedBox(height: 16.h),
        Column(
          children: [
            _buildLanguageCheckbox('узбекский', 'uzbek'),
            SizedBox(height: 16.h),
            _buildLanguageCheckbox('русский', 'russian'),
            SizedBox(height: 16.h),
            _buildLanguageCheckbox('английский', 'english'),
            SizedBox(height: 16.h),
            CustomInputField(
              placeholder: 'Другие языки(впишите сюда)',
              height: 37.h,
              controller: controller.otherLanguagesController,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildLanguageCheckbox(String label, String value) {
    return Row(
      children: [
        Obx(() => GestureDetector(
              onTap: () => controller.toggleLanguage(value),
              child: Container(
                width: 20.h,
                height: 20.h,
                decoration: BoxDecoration(
                  border: Border.all(color: appTheme.colorFFFF98),
                  borderRadius: BorderRadius.circular(2.h),
                  color: controller.selectedLanguages.contains(value)
                      ? Color(0xFFFF9800)
                      : appTheme.transparentCustom,
                ),
                child: controller.selectedLanguages.contains(value)
                    ? Icon(
                        Icons.check,
                        color: appTheme.whiteCustom,
                        size: 12.h,
                      )
                    : null,
              ),
            )),
        SizedBox(width: 12.h),
        Text(
          label,
          style: TextStyleHelper.instance.body12Medium
              .copyWith(color: appTheme.whiteCustom),
        ),
      ],
    );
  }

  Widget _buildProfileSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Профиль*',
          style: TextStyleHelper.instance.title20SemiBold,
        ),
        SizedBox(height: 16.h),
        CustomDropdown<String>(
          items: [
            CustomDropdownItem(value: 'actor', text: 'Актер'),
            CustomDropdownItem(value: 'model', text: 'Модель'),
            CustomDropdownItem(value: 'dancer', text: 'Танцор'),
            CustomDropdownItem(value: 'singer', text: 'Певец'),
            CustomDropdownItem(value: 'presenter', text: 'Ведущий'),
          ],
          hint: 'Вид деятельности',
          onChanged: (value) => controller.setActivityType(value),
          height: 37.h,
        ),
        SizedBox(height: 12.h),
        CustomInputField(
          placeholder: 'Опыт работы',
          height: 37.h,
          controller: controller.workExperienceController,
        ),
        SizedBox(height: 12.h),
        CustomInputField(
          placeholder: 'Навыки и специализация',
          height: 37.h,
          controller: controller.skillsController,
        ),
      ],
    );
  }

  Widget _buildAboutSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'О себе*',
          style: TextStyleHelper.instance.title20SemiBold,
        ),
        SizedBox(height: 16.h),
        CustomTextArea(
          hintText: 'Расскажите о себе',
          controller: controller.aboutController,
          isRequired: true,
        ),
        SizedBox(height: 12.h),
        CustomInputField(
          inputType: CustomInputType.file,
          placeholder: 'Добавьте фото',
          height: 37.h,
          onFileSelected: (files) => controller.handlePhotoSelection(files),
        ),
        SizedBox(height: 12.h),
        CustomInputField(
          inputType: CustomInputType.file,
          placeholder: 'Прикрепите портфолио (если имеется)',
          height: 37.h,
          onFileSelected: (files) => controller.handlePortfolioSelection(files),
        ),
      ],
    );
  }

  Widget _buildValidationNotice() {
    return Center(
      child: Text(
        'Проверьте, всё ли заполнено правильно, и нажмите «Отправить» ниже.',
        textAlign: TextAlign.center,
        style: TextStyleHelper.instance.body12Medium
            .copyWith(color: appTheme.whiteCustom, height: 1.2),
      ),
    );
  }

  Widget _buildSubmitButton() {
    return Center(
      child: ElevatedButton(
        onPressed: () => controller.submitForm(),
        style: ElevatedButton.styleFrom(
          backgroundColor: appTheme.colorFFFF98,
          foregroundColor: appTheme.whiteCustom,
          padding: EdgeInsets.symmetric(horizontal: 48.h, vertical: 16.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(27.h),
          ),
        ),
        child: Text(
          'Отправить',
          style: TextStyleHelper.instance.body14Medium,
        ),
      ),
    );
  }
}
