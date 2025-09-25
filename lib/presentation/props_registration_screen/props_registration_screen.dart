import 'package:flutter/material.dart';

import '../../core/app_export.dart';
import '../../widgets/common_bottom_navigation.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_image_view.dart';
import '../../widgets/custom_input_field.dart';
import '../../widgets/custom_dropdown.dart';
import './controller/props_registration_controller.dart';

class PropsRegistrationScreen extends StatelessWidget {
  PropsRegistrationScreen({Key? key}) : super(key: key);

  final PropsRegistrationController controller = Get.put(PropsRegistrationController());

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
                            'Реквизиты',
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

                          // Props Information Section
                          _buildPropsInformationSection(),

                          SizedBox(height: 24.h),

                          // Instruction Text
                          Text(
                            'Проверьте, всё ли заполнено правильно, и нажмите «Отправить» ниже.',
                            style: TextStyleHelper.instance.label9MediumMontserrat,
                          ),

                          SizedBox(height: 16.h),

                          // Debug Autofill Button - REMOVED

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

  Widget _buildPropsInformationSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Информация о реквизитах*',
          style:
              TextStyleHelper.instance.title20SemiBold.copyWith(height: 1.25),
        ),
        SizedBox(height: 16.h),
        // Subcategory dropdown
        Obx(() => controller.isLoadingCategoryData.value
            ? Center(child: CircularProgressIndicator())
            : controller.subcategories.isEmpty
                ? CustomInputField(
                    placeholder: 'Подкатегория (загрузка...)',
                    height: 37.h,
                    controller: TextEditingController(),
                    enabled: false,
                  )
                : CustomDropdown<String>(
                    items: controller.subcategories.map((subcat) => 
                      CustomDropdownItem<String>(
                        value: subcat['id'].toString(),
                        text: subcat['name'].toString(),
                      )
                    ).toList(),
                    selectedValue: controller.selectedSubcategoryId.value.isEmpty 
                        ? null 
                        : controller.selectedSubcategoryId.value,
                    hint: 'Выберите подкатегорию',
                    height: 37.h,
                    onChanged: (value) => controller.onSubcategoryChanged(value),
                  )),
        SizedBox(height: 12.h),
        // Service group dropdown
        Obx(() => controller.serviceGroups.isEmpty
            ? SizedBox.shrink()
            : CustomDropdown<String>(
                items: controller.serviceGroups.map((group) => 
                  CustomDropdownItem<String>(
                    value: group['id'].toString(),
                    text: group['name'].toString(),
                  )
                ).toList(),
                selectedValue: controller.selectedServiceGroupId.value.isEmpty 
                    ? null 
                    : controller.selectedServiceGroupId.value,
                hint: 'Выберите группу услуг',
                height: 37.h,
                onChanged: (value) => controller.onServiceGroupChanged(value),
              )),
        SizedBox(height: 12.h),
        CustomInputField(
          placeholder: 'Название реквизита',
          height: 37.h,
          controller: controller.propNameController,
          onChanged: (value) => controller.onPropNameChanged(value),
        ),
        SizedBox(height: 12.h),
        CustomInputField(
          placeholder: 'Тип/категория реквизита',
          height: 37.h,
          controller: controller.propTypeController,
          onChanged: (value) => controller.onPropTypeChanged(value),
        ),
        SizedBox(height: 12.h),
        CustomInputField(
          placeholder: 'Описание',
          height: 74.h,
          controller: controller.descriptionController,
          onChanged: (value) => controller.onDescriptionChanged(value),
        ),
        SizedBox(height: 12.h),
        CustomInputField(
          placeholder: 'Состояние (новый, хороший, удовлетворительный)',
          height: 37.h,
          controller: controller.conditionController,
          onChanged: (value) => controller.onConditionChanged(value),
        ),
        SizedBox(height: 12.h),
        CustomInputField(
          placeholder: 'Размер/габариты',
          height: 37.h,
          controller: controller.sizeController,
          onChanged: (value) => controller.onSizeChanged(value),
        ),
        SizedBox(height: 12.h),
        CustomInputField(
          placeholder: 'Цвет/материал',
          height: 37.h,
          controller: controller.colorMaterialController,
          onChanged: (value) => controller.onColorMaterialChanged(value),
        ),
        SizedBox(height: 12.h),
        CustomInputField(
          placeholder: 'Эпоха/стиль (если применимо)',
          height: 37.h,
          controller: controller.eraStyleController,
          onChanged: (value) => controller.onEraStyleChanged(value),
        ),
        SizedBox(height: 12.h),
        CustomInputField(
          placeholder: 'Количество доступных единиц',
          height: 37.h,
          controller: controller.quantityController,
          onChanged: (value) => controller.onQuantityChanged(value),
        ),
        SizedBox(height: 12.h),
        CustomInputField(
          placeholder: 'Цена за единицу/день',
          height: 37.h,
          controller: controller.priceController,
          onChanged: (value) => controller.onPriceChanged(value),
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
          inputType: CustomInputType.file,
          placeholder: 'Добавьте фото',
          height: 37.h,
          onFileSelected: (files) => controller.onPhotoSelected(files),
        ),
      ],
    );
  }

}