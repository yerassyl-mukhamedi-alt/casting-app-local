import 'package:flutter/material.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_dropdown.dart';
import '../../widgets/custom_image_view.dart';
import '../../widgets/custom_input_field.dart';
import '../../widgets/custom_text_area.dart';
import '../../widgets/common_bottom_navigation.dart';
import './controller/casting_service_registration_controller.dart';
import './widgets/basic_skills_checkbox_widget.dart';
import './widgets/driving_skills_checkbox_widget.dart';
import './widgets/language_checkbox_widget.dart';
import './widgets/license_categories_checkbox_widget.dart';
import './widgets/transmission_checkbox_widget.dart';

class CastingServiceRegistrationScreen extends StatelessWidget {
  CastingServiceRegistrationScreen({Key? key}) : super(key: key);

  final CastingServiceRegistrationController controller = Get.put(CastingServiceRegistrationController());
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
              _buildBreadcrumb(),
              SizedBox(height: 20.h),
              _buildAutofillButton(),
              SizedBox(height: 16.h),
              _buildMainForm(),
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

  Widget _buildBreadcrumb() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 24.h, vertical: 16.h),
      child: Row(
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
            'Кастинг',
            style: TextStyleHelper.instance.body12SemiBold,
          ),
        ],
      ),
    );
  }

  Widget _buildAutofillButton() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 0.h),
      child: CustomButton(
        variant: CustomButtonVariant.textOnly,
        text: 'Автозаполнение (тест)',
        backgroundColor: appTheme.colorFFF78D,
        textColor: appTheme.blackCustom,
        fontSize: 14.h,
        fontWeight: FontWeight.w600,
        height: 48.h,
        borderRadius: 8.h,
        onPressed: () => controller.autofillForm(),
      ),
    );
  }

  Widget _buildMainForm() {
    return Form(
      key: controller.formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildGeneralInformationSection(),
          SizedBox(height: 24.h),
          _buildContactInformationSection(),
          SizedBox(height: 24.h),
          _buildSocialMediaSection(),
          SizedBox(height: 24.h),
          _buildLanguageSkillsSection(),
          SizedBox(height: 24.h),
          _buildPhysicalDataSection(),
          SizedBox(height: 24.h),
          _buildActivitiesSection(),
          SizedBox(height: 24.h),
          _buildDrivingSkillsSection(),
          SizedBox(height: 24.h),
          _buildAboutSection(),
          SizedBox(height: 24.h),
          _buildFormNotice(),
          SizedBox(height: 24.h),
          _buildSubmitButton(),
        ],
      ),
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
          inputType: CustomInputType.text,
          placeholder: 'Имя',
          height: 37.h,
          controller: controller.firstNameController,
          isRequired: true,
          validator: (value) =>
              value?.isEmpty == true ? 'Поле обязательно' : null,
        ),
        SizedBox(height: 12.h),
        CustomInputField(
          inputType: CustomInputType.text,
          placeholder: 'Фамилия',
          height: 37.h,
          controller: controller.lastNameController,
          isRequired: true,
          validator: (value) =>
              value?.isEmpty == true ? 'Поле обязательно' : null,
        ),
        SizedBox(height: 12.h),
        CustomInputField(
          inputType: CustomInputType.text,
          placeholder: 'Отчество',
          height: 37.h,
          controller: controller.patronymicController,
        ),
        SizedBox(height: 12.h),
        CustomDropdown<String>(
          items: [
            CustomDropdownItem(value: 'male', text: 'Мужской'),
            CustomDropdownItem(value: 'female', text: 'Женский'),
          ],
          hint: 'Пол',
          height: 37.h,
          onChanged: (value) => controller.setGender(value),
        ),
        SizedBox(height: 12.h),
        CustomInputField(
          inputType: CustomInputType.text,
          placeholder: 'Дата рождения (пример-03.04.2004)',
          height: 37.h,
          controller: controller.birthDateController,
          isRequired: true,
          validator: (value) =>
              value?.isEmpty == true ? 'Поле обязательно' : null,
        ),
        SizedBox(height: 12.h),
        CustomInputField(
          inputType: CustomInputType.text,
          placeholder: 'Гражданство (название страны)',
          height: 37.h,
          controller: controller.citizenshipController,
        ),
        SizedBox(height: 12.h),
        CustomInputField(
          inputType: CustomInputType.text,
          placeholder: 'Национальность',
          height: 37.h,
          controller: controller.nationalityController,
        ),
        SizedBox(height: 12.h),
        Obx(() => controller.isLoadingCities.value
            ? Container(
                height: 37.h,
                decoration: BoxDecoration(
                  color: appTheme.gray800.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(8.h),
                ),
                child: Center(
                  child: SizedBox(
                    width: 20.h,
                    height: 20.h,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white.withOpacity(0.5)),
                    ),
                  ),
                ),
              )
            : CustomDropdown<String>(
                items: controller.cities
                    .map((city) => CustomDropdownItem(
                          value: city['id'].toString(),
                          text: city['name'].toString(),
                        ))
                    .toList(),
                hint: 'Город/область',
                height: 37.h,
                selectedValue: controller.selectedCityId.value.isEmpty ? null : controller.selectedCityId.value,
                onChanged: (value) {
                  if (value != null) {
                    final city = controller.cities.firstWhere(
                      (c) => c['id'].toString() == value,
                      orElse: () => {'id': '', 'name': ''},
                    );
                    controller.selectCity(value, city['name'].toString());
                  }
                },
              )),
        SizedBox(height: 12.h),
        CustomDropdown<String>(
          items: [
            CustomDropdownItem(value: 'day', text: 'Дневная'),
            CustomDropdownItem(value: 'night', text: 'Ночная'),
            CustomDropdownItem(value: 'flexible', text: 'Гибкая'),
          ],
          hint: 'Смена',
          height: 37.h,
          onChanged: (value) => controller.setShift(value),
        ),
        SizedBox(height: 12.h),
        CustomInputField(
          inputType: CustomInputType.text,
          placeholder: 'Цена за смену',
          height: 37.h,
          controller: controller.shiftPriceController,
        ),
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
          inputType: CustomInputType.text,
          placeholder: 'Номер телефона',
          height: 37.h,
          controller: controller.phoneController,
          isRequired: true,
          validator: (value) =>
              value?.isEmpty == true ? 'Поле обязательно' : null,
        ),
        SizedBox(height: 12.h),
        CustomInputField(
          inputType: CustomInputType.text,
          placeholder: 'Электронная почта',
          height: 37.h,
          controller: controller.emailController,
          isRequired: true,
          validator: (value) =>
              value?.isEmpty == true ? 'Поле обязательно' : null,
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
          inputType: CustomInputType.text,
          placeholder: 'instagram',
          height: 37.h,
          controller: controller.instagramController,
        ),
        SizedBox(height: 12.h),
        CustomInputField(
          inputType: CustomInputType.text,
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
        Obx(() => Column(
              children: List.generate(
                controller.languageSkills.length,
                (index) {
                  final language = controller.languageSkills[index];
                  return LanguageCheckboxWidget(
                    language: language,
                    isSelected: language.isSelected?.value ?? false,
                    onChanged: (value) => controller.toggleLanguageSelection(index),
                  );
                },
              ),
            )),
        SizedBox(height: 12.h),
        CustomInputField(
          inputType: CustomInputType.text,
          placeholder: 'Другие языки(впишите сюда)',
          height: 37.h,
          controller: controller.otherLanguagesController,
        ),
      ],
    );
  }

  Widget _buildPhysicalDataSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Внешние данные*',
          style: TextStyleHelper.instance.title20SemiBold,
        ),
        SizedBox(height: 16.h),
        CustomDropdown<String>(
          items: [
            CustomDropdownItem(value: 'european', text: 'Европейский'),
            CustomDropdownItem(value: 'asian', text: 'Азиатский'),
            CustomDropdownItem(value: 'mixed', text: 'Смешанный'),
          ],
          hint: 'Тип внешности',
          height: 37.h,
          onChanged: (value) => controller.setAppearanceType(value),
        ),
        SizedBox(height: 12.h),
        CustomInputField(
          inputType: CustomInputType.text,
          placeholder: 'Рост',
          height: 37.h,
          controller: controller.heightController,
        ),
        SizedBox(height: 12.h),
        CustomInputField(
          inputType: CustomInputType.text,
          placeholder: 'Вес',
          height: 37.h,
          controller: controller.weightController,
        ),
        SizedBox(height: 12.h),
        CustomInputField(
          inputType: CustomInputType.text,
          placeholder: 'Размер одежды (пример - XS)',
          height: 37.h,
          controller: controller.clothingSizeController,
        ),
        SizedBox(height: 12.h),
        CustomInputField(
          inputType: CustomInputType.text,
          placeholder: 'Размер обуви',
          height: 37.h,
          controller: controller.shoeSizeController,
        ),
        SizedBox(height: 12.h),
        CustomInputField(
          inputType: CustomInputType.text,
          placeholder: 'Цвет глаз',
          height: 37.h,
          controller: controller.eyeColorController,
        ),
        SizedBox(height: 12.h),
        CustomInputField(
          inputType: CustomInputType.text,
          placeholder: 'Цвет волос',
          height: 37.h,
          controller: controller.hairColorController,
        ),
      ],
    );
  }

  Widget _buildActivitiesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Деятельность',
          style: TextStyleHelper.instance.title20SemiBold,
        ),
        SizedBox(height: 16.h),
        _buildBasicSkillsSubsection(),
        SizedBox(height: 24.h),
        _buildSportsSubsection(),
        SizedBox(height: 24.h),
        _buildDanceSubsection(),
        SizedBox(height: 24.h),
        _buildInstrumentSubsection(),
        SizedBox(height: 24.h),
        _buildOtherSkillsSubsection(),
      ],
    );
  }

  Widget _buildBasicSkillsSubsection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Основные навыки',
          style: TextStyleHelper.instance.body14Medium,
        ),
        SizedBox(height: 12.h),
        Obx(() => Column(
              children: controller.basicSkills.map((skill) {
                return BasicSkillsCheckboxWidget(
                  skill: skill,
                  isSelected: skill.isSelected?.value ?? false,
                  onChanged: (value) => controller.toggleBasicSkillSelection(
                      controller.basicSkills.indexOf(skill)),
                );
              }).toList(),
            )),
      ],
    );
  }

  Widget _buildSportsSubsection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Спорт и единоборства',
          style: TextStyleHelper.instance.body14Medium,
        ),
        SizedBox(height: 12.h),
        CustomDropdown<String>(
          items: [
            CustomDropdownItem(value: 'boxing', text: 'Бокс'),
            CustomDropdownItem(value: 'karate', text: 'Карате'),
            CustomDropdownItem(value: 'football', text: 'Футбол'),
            CustomDropdownItem(value: 'basketball', text: 'Баскетбол'),
          ],
          hint: 'Выберите вид',
          height: 37.h,
          onChanged: (value) => controller.setSportsType(value),
        ),
      ],
    );
  }

  Widget _buildDanceSubsection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Танцы',
          style: TextStyleHelper.instance.body14Medium,
        ),
        SizedBox(height: 12.h),
        CustomDropdown<String>(
          items: [
            CustomDropdownItem(value: 'ballet', text: 'Балет'),
            CustomDropdownItem(value: 'modern', text: 'Современный'),
            CustomDropdownItem(value: 'hip-hop', text: 'Хип-хоп'),
            CustomDropdownItem(value: 'folk', text: 'Народный'),
          ],
          hint: 'Выберите вид',
          height: 37.h,
          onChanged: (value) => controller.setDanceType(value),
        ),
      ],
    );
  }

  Widget _buildInstrumentSubsection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Музыкальные инструменты',
          style: TextStyleHelper.instance.body14Medium,
        ),
        SizedBox(height: 12.h),
        CustomDropdown<String>(
          items: [
            CustomDropdownItem(value: 'piano', text: 'Фортепиано'),
            CustomDropdownItem(value: 'guitar', text: 'Гитара'),
            CustomDropdownItem(value: 'violin', text: 'Скрипка'),
            CustomDropdownItem(value: 'drums', text: 'Барабаны'),
          ],
          hint: 'Выберите вид',
          height: 37.h,
          onChanged: (value) => controller.setInstrumentType(value),
        ),
      ],
    );
  }

  Widget _buildOtherSkillsSubsection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Другие навыки',
          style: TextStyleHelper.instance.body14Medium,
        ),
        SizedBox(height: 12.h),
        CustomInputField(
          inputType: CustomInputType.text,
          placeholder: 'Впишите сюда',
          height: 37.h,
          controller: controller.otherSkillsController,
        ),
      ],
    );
  }

  Widget _buildDrivingSkillsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Навыки вождения',
          style: TextStyleHelper.instance.title20SemiBold,
        ),
        SizedBox(height: 16.h),
        _buildVehicleTypesSubsection(),
        SizedBox(height: 24.h),
        _buildLicenseCategoriesSubsection(),
        SizedBox(height: 24.h),
        _buildTransmissionSubsection(),
      ],
    );
  }

  Widget _buildVehicleTypesSubsection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Виды транспортных средств',
          style: TextStyleHelper.instance.body14Medium,
        ),
        SizedBox(height: 12.h),
        Obx(() => Column(
              children: controller.vehicleTypes.map((vehicle) {
                return DrivingSkillsCheckboxWidget(
                  skill: vehicle,
                  isSelected: vehicle.isSelected?.value ?? false,
                  onChanged: (value) => controller.toggleVehicleTypeSelection(
                      controller.vehicleTypes.indexOf(vehicle)),
                );
              }).toList(),
            )),
      ],
    );
  }

  Widget _buildLicenseCategoriesSubsection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Категории водительских прав',
          style: TextStyleHelper.instance.body14Medium,
        ),
        SizedBox(height: 12.h),
        Obx(() => Column(
              children: controller.licenseCategories.map((license) {
                return LicenseCategoriesCheckboxWidget(
                  license: license,
                  isSelected: license.isSelected?.value ?? false,
                  onChanged: (value) =>
                      controller.toggleLicenseCategorySelection(
                          controller.licenseCategories.indexOf(license)),
                );
              }).toList(),
            )),
      ],
    );
  }

  Widget _buildTransmissionSubsection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Коробка передач',
          style: TextStyleHelper.instance.body14Medium,
        ),
        SizedBox(height: 12.h),
        Obx(() => Column(
              children: controller.transmissionTypes.map((transmission) {
                return TransmissionCheckboxWidget(
                  transmission: transmission,
                  isSelected: transmission.isSelected?.value ?? false,
                  onChanged: (value) => controller.toggleTransmissionSelection(
                      controller.transmissionTypes.indexOf(transmission)),
                );
              }).toList(),
            )),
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
          controller: controller.aboutMeController,
          hintText: 'Расскажите о себе',
          isRequired: true,
          maxLines: 3,
          minLines: 1,
        ),
        SizedBox(height: 12.h),
        CustomInputField(
          inputType: CustomInputType.file,
          placeholder: 'Добавьте фото*',
          height: 37.h,
          onFileSelected: (files) => controller.setPhotos(files),
          isRequired: true,
        ),
        SizedBox(height: 12.h),
        CustomInputField(
          inputType: CustomInputType.file,
          placeholder: 'Прикрепите портфолио',
          height: 37.h,
          onFileSelected: (files) => controller.setPortfolio(files),
        ),
      ],
    );
  }

  Widget _buildFormNotice() {
    return Center(
      child: Text(
        'Проверьте, всё ли заполнено правильно, и нажмите «Отправить» ниже.',
        textAlign: TextAlign.center,
        style: TextStyleHelper.instance.label9.copyWith(height: 1.2),
      ),
    );
  }

  Widget _buildSubmitButton() {
    return Center(
      child: CustomButton(
        variant: CustomButtonVariant.textOnly,
        text: 'Отправить',
        onPressed: () => controller.submitForm(),
        backgroundColor: appTheme.colorFFF78D,
        textColor: appTheme.whiteCustom,
        width: 172.h,
        height: 55.h,
        borderRadius: 27.h,
        fontSize: 14.fSize,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}
