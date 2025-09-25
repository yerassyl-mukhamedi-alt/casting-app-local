import 'package:flutter/material.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_image_view.dart';
import '../../widgets/custom_input_field.dart';
import '../../widgets/custom_phone_input.dart';
import '../../widgets/common_bottom_navigation.dart';
import './controller/registration_controller.dart';

class RegistrationScreen extends StatelessWidget {
  RegistrationScreen({Key? key}) : super(key: key);

  final RegistrationController controller = Get.put(RegistrationController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appTheme.colorFF0000,
      body: Container(
        height: 891.h,
        width: 393.h,
        decoration: BoxDecoration(
          color: appTheme.colorFF0000,
          image: DecorationImage(
            image: AssetImage(ImageConstant.imgGroupGray90007891x391),
            fit: BoxFit.cover,
          
            opacity: 0.3,
          ),
        ),
        child: Column(
          children: [
            _buildHeaderSection(),
            _buildRegistrationForm(),
          ],
        ),
      ),
      bottomNavigationBar: CommonBottomNavigation.buildBottomNavigation(selectedIndex: 4),
    );
  }

  Widget _buildHeaderSection() {
    return Container(
      height: 228.h,
      width: 300.h,
      child: Stack(
        children: [
          CustomImageView(
            imagePath: ImageConstant.img1206x228,
            height: 206.h,
            width: 228.h,
            alignment: Alignment.topLeft,
          ),
          Positioned(
            top: 16.h,
            left: 16.h,
            child: Row(
              children: [
                Container(
                  width: 32.h,
                  height: 32.h,
                  decoration: BoxDecoration(
                    color: appTheme.colorFFDC26,
                    borderRadius: BorderRadius.circular(4.h),
                  ),
                  child: Center(
                    child: Text(
                      'UZ',
                      style: TextStyleHelper.instance.body14Bold2
                          .copyWith(color: appTheme.whiteCustom),
                    ),
                  ),
                ),
                SizedBox(width: 8.h),
                Text(
                  'CASTING',
                  style: TextStyleHelper.instance.title18SemiBold,
                ),
              ],
            ),
          ),
          Positioned(
            top: 180.h,
            left: 78.h,
            child: Container(
              width: 222.h,
              height: 48.h,
              child: Text(
                'Регистрация',
                style: TextStyleHelper.instance.headline32SemiBold
                    .copyWith(height: 1.25),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRegistrationForm() {
    return Expanded(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.h),
        child: Column(
          children: [
            SizedBox(height: 64.h),
            Obx(() => CustomPhoneInput(
              controller: controller.contactController,
              selectedCountry: controller.selectedCountry.value,
              onCountryChanged: controller.onCountryChanged,
              onChanged: (value) => controller.handleInputChange(),
              placeholder: 'Номер телефона',
              width: 360.h,
              height: 56.h,
            )),
            SizedBox(height: 24.h),
            Obx(() => CustomInputField(
                  inputType: controller.showPassword.value
                      ? CustomInputType.text
                      : CustomInputType.text,
                  placeholder: 'Придумайте пароль',
                  width: 360.h,
                  height: 44.h,
                  controller: controller.passwordController,
                  suffixIcon: ImageConstant.imgRegularEye,
                  onSuffixIconTap: () => controller.togglePasswordVisibility(),
                  onChanged: (value) => controller.handleInputChange(),
                )),
            SizedBox(height: 32.h),
            _buildTermsCheckbox(),
            SizedBox(height: 32.h),
            _buildRegistrationButton(),
            SizedBox(height: 16.h),
            _buildGoogleSignInButton(),
            SizedBox(height: 24.h),
            _buildLoginLink(),
          ],
        ),
      ),
    );
  }

  Widget _buildTermsCheckbox() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Obx(() => GestureDetector(
              onTap: () => controller.toggleTermsAcceptance(),
              child: Container(
                width: 20.h,
                height: 20.h,
                decoration: BoxDecoration(
                  color: controller.termsAccepted.value
                      ? Color(0xFFF68D2E)
                      : appTheme.transparentCustom,
                  border: Border.all(
                    color: controller.termsAccepted.value
                        ? Color(0xFFF68D2E)
                        : appTheme.colorFF8080,
                    width: 1.h,
                  ),
                  borderRadius: BorderRadius.circular(2.h),
                ),
                child: controller.termsAccepted.value
                    ? CustomImageView(
                        imagePath: ImageConstant.imgDuotoneCheck,
                        height: 14.h,
                        width: 14.h,
                      )
                    : SizedBox(),
              ),
            )),
        SizedBox(width: 12.h),
        Expanded(
          child: GestureDetector(
            onTap: () => controller.toggleTermsAcceptance(),
            child: Text(
              'Я соглашаюсь с Условиями использования и Политикой конфиденциальности UZCASTING',
              style:
                  TextStyleHelper.instance.body12Regular.copyWith(height: 1.33),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRegistrationButton() {
    return Center(
      child: Obx(() => GestureDetector(
            onTap: controller.canRegister.value
                ? () => controller.handleRegistration()
                : null,
            child: Opacity(
              opacity: controller.canRegister.value ? 1.0 : 0.5,
              child: Container(
                width: 263.h,
                height: 48.h,
                decoration: BoxDecoration(
                  color: appTheme.colorFFF68D,
                  borderRadius: BorderRadius.circular(24.h),
                ),
                child: Center(
                  child: Obx(() => Text(
                        controller.isRegistering.value
                            ? 'Регистрация...'
                            : 'Зарегистрироваться',
                        style: TextStyleHelper.instance.body14Bold2.copyWith(
                            color: appTheme.whiteCustom, height: 1.29),
                      )),
                ),
              ),
            ),
          )),
    );
  }

  Widget _buildGoogleSignInButton() {
    return Center(
      child: GestureDetector(
        onTap: () => controller.handleGoogleSignIn(),
        child: Container(
          width: 263.h,
          height: 48.h,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24.h),
            border: Border.all(
              color: Colors.grey.shade300,
              width: 1,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/images/google_logo.png',
                height: 24.h,
                width: 24.h,
              ),
              SizedBox(width: 12.h),
              Text(
                'Войти через Google',
                style: TextStyleHelper.instance.body14Bold2.copyWith(
                  color: Colors.black87,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLoginLink() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Уже есть аккаунт? ',
          style: TextStyleHelper.instance.body14
              .copyWith(color: appTheme.blackCustom),
        ),
        GestureDetector(
          onTap: () => Get.offNamed(AppRoutes.loginScreen),
          child: Text(
            'Войти',
            style: TextStyleHelper.instance.body14Bold2
                .copyWith(color: appTheme.colorFFF68D),
          ),
        ),
      ],
    );
  }
}
