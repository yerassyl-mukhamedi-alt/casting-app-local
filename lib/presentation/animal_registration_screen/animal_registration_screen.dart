import 'package:flutter/material.dart';

import '../../core/app_export.dart';
import '../../widgets/common_bottom_navigation.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_image_view.dart';
import '../../widgets/custom_input_field.dart';
import '../../widgets/custom_dropdown.dart';
import './controller/animal_registration_controller.dart';

class AnimalRegistrationScreen extends StatelessWidget {
  AnimalRegistrationScreen({Key? key}) : super(key: key);

  final AnimalRegistrationController controller = Get.put(AnimalRegistrationController());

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
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Breadcrumb
                    Padding(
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
                            'Специалисты',
                            style: TextStyleHelper.instance.body12SemiBoldMontserrat
                                .copyWith(color: appTheme.whiteCustom),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 32.h),
                    // Form Content
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.h),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // General Information Section
                          _buildGeneralInformationSection(),

                          SizedBox(height: 24.h),

                          // Social Media Section
                          _buildSocialMediaSection(),

                          SizedBox(height: 24.h),

                          // Animal Information Section
                          _buildAnimalInformationSection(),

                          SizedBox(height: 24.h),

                          // Instruction Text
                          Text(
                            'Проверьте, всё ли заполнено правильно, и нажмите «Отправить» ниже.',
                            style: TextStyleHelper.instance.label9MediumMontserrat,
                          ),

                          SizedBox(height: 16.h),

                          // Submit Button
                          Center(
                            child: CustomButton(
                              variant: CustomButtonVariant.textOnly,
                              text: 'Отправить',
                              width: 172.h,
                              height: 55.h,
                              backgroundColor: appTheme.colorFFF78D,
                              textColor: appTheme.whiteCustom,
                              borderRadius: 27.h,
                              fontSize: 14.fSize,
                              fontWeight: FontWeight.w500,
                              onPressed: () => controller.onSubmitPressed(),
                            ),
                          ),

                          SizedBox(height: 100.h),
                        ],
                      ),
                    ),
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

  Widget _buildGeneralInformationSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Общая информация*',
          style:
              TextStyleHelper.instance.title20SemiBold.copyWith(height: 1.25),
        ),
        SizedBox(height: 16.h),
        CustomInputField(
          placeholder: 'Имя/название компании',
          height: 37.h,
          controller: controller.companyNameController,
          onChanged: (value) => controller.onCompanyNameChanged(value),
        ),
        SizedBox(height: 12.h),
        CustomInputField(
          placeholder: 'Номер телефона',
          height: 37.h,
          controller: controller.phoneController,
          onChanged: (value) => controller.onPhoneChanged(value),
        ),
        SizedBox(height: 12.h),
        CustomInputField(
          placeholder: 'Электронная почта',
          height: 37.h,
          controller: controller.emailController,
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
          style:
              TextStyleHelper.instance.title20SemiBold.copyWith(height: 1.25),
        ),
        SizedBox(height: 16.h),
        CustomInputField(
          placeholder: 'instagram',
          height: 37.h,
          controller: controller.instagramController,
          onChanged: (value) => controller.onInstagramChanged(value),
        ),
        SizedBox(height: 12.h),
        CustomInputField(
          placeholder: 'tiktok',
          height: 37.h,
          controller: controller.tiktokController,
          onChanged: (value) => controller.onTiktokChanged(value),
        ),
      ],
    );
  }

  Widget _buildAnimalInformationSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Информация о животном*',
          style:
              TextStyleHelper.instance.title20SemiBold.copyWith(height: 1.25),
        ),
        SizedBox(height: 16.h),
        CustomInputField(
          placeholder: 'Вид животного',
          height: 37.h,
          controller: controller.animalTypeController,
          onChanged: (value) => controller.onAnimalTypeChanged(value),
        ),
        SizedBox(height: 12.h),
        CustomInputField(
          placeholder: 'Порода',
          height: 37.h,
          controller: controller.breedController,
          onChanged: (value) => controller.onBreedChanged(value),
        ),
        SizedBox(height: 12.h),
        CustomInputField(
          placeholder: 'Пол и возраст',
          height: 37.h,
          controller: controller.ageGenderController,
          onChanged: (value) => controller.onAgeGenderChanged(value),
        ),
        SizedBox(height: 12.h),
        CustomInputField(
          placeholder: 'Размер, рост, вес',
          height: 37.h,
          controller: controller.sizeWeightController,
          onChanged: (value) => controller.onSizeWeightChanged(value),
        ),
        SizedBox(height: 12.h),
        CustomInputField(
          placeholder: 'Окрас',
          height: 37.h,
          controller: controller.colorController,
          onChanged: (value) => controller.onColorChanged(value),
        ),
        SizedBox(height: 12.h),
        CustomInputField(
          placeholder: 'Опыт участия в съемках',
          height: 37.h,
          controller: controller.filmingExperienceController,
          onChanged: (value) => controller.onFilmingExperienceChanged(value),
        ),
        SizedBox(height: 12.h),
        CustomInputField(
          placeholder: 'Дополнительная информация (необязательно)',
          height: 37.h,
          controller: controller.additionalInfoController,
          onChanged: (value) => controller.onAdditionalInfoChanged(value),
        ),
        SizedBox(height: 12.h),
        CustomInputField(
          placeholder: 'Цена (смена)',
          height: 37.h,
          controller: controller.priceController,
          onChanged: (value) => controller.onPriceChanged(value),
        ),
        SizedBox(height: 12.h),
        CustomInputField(
          inputType: CustomInputType.file,
          placeholder: 'Добавьте фото',
          height: 37.h,
          onFileSelected: (files) => controller.onPhotoSelected(files),
        ),
      ],
    );
  }

}
