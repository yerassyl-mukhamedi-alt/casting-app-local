import 'package:flutter/material.dart';
import 'controller/login_controller.dart';
import '../../core/app_export.dart';
import '../../widgets/custom_input_field.dart';
import '../../widgets/custom_phone_input.dart';
import '../../widgets/custom_image_view.dart';

class LoginScreen extends GetWidget<LoginController> {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appTheme.blackCustom,
      body: Container(
        height: double.maxFinite,
        width: double.maxFinite,
        decoration: BoxDecoration(
          color: appTheme.blackCustom,
          image: DecorationImage(
            image: AssetImage(ImageConstant.imgGroupGray90007891x391),
            fit: BoxFit.cover,
          
            opacity: 0.3,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.h),
              child: Column(
                children: [
                  SizedBox(height: 60.h),
                  _buildLogo(),
                  SizedBox(height: 80.h),
                  _buildTitle(),
                  SizedBox(height: 40.h),
                  _buildLoginForm(),
                  SizedBox(height: 32.h),
                  _buildLoginButton(),
                  SizedBox(height: 16.h),
                  _buildGoogleSignInButton(),
                  SizedBox(height: 16.h),
                  _buildForgotPassword(),
                  SizedBox(height: 100.h),
                  _buildRegisterLink(),
                  SizedBox(height: 40.h),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLogo() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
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
          style: TextStyleHelper.instance.title18SemiBold
              .copyWith(color: appTheme.whiteCustom),
        ),
      ],
    );
  }

  Widget _buildTitle() {
    return Text(
      'Вход',
      style: TextStyleHelper.instance.headline32SemiBold.copyWith(
        color: appTheme.whiteCustom,
      ),
    );
  }

  Widget _buildLoginForm() {
    return Column(
      children: [
        Obx(() => CustomPhoneInput(
          controller: controller.phoneController,
          selectedCountry: controller.selectedCountry.value,
          onCountryChanged: controller.onCountryChanged,
          onChanged: (_) => controller.handleInputChange(),
          placeholder: 'Номер телефона',
          width: double.infinity,
          height: 56.h,
        )),
        SizedBox(height: 16.h),
        CustomInputField(
          inputType: CustomInputType.text,
          placeholder: 'Пароль',
          controller: controller.passwordController,
          onChanged: (_) => controller.handleInputChange(),
          width: double.infinity,
          height: 56.h,
        ),
      ],
    );
  }

  Widget _buildLoginButton() {
    return Center(
      child: Obx(() => GestureDetector(
            onTap: controller.canLogin.value && !controller.isLoading.value
                ? () => controller.handleLogin()
                : null,
            child: Opacity(
              opacity: controller.canLogin.value && !controller.isLoading.value 
                  ? 1.0 
                  : 0.5,
              child: Container(
                width: double.infinity,
                height: 56.h,
                decoration: BoxDecoration(
                  color: appTheme.colorFFF68D,
                  borderRadius: BorderRadius.circular(28.h),
                ),
                child: Center(
                  child: Text(
                    controller.isLoading.value ? 'Вход...' : 'Войти',
                    style: TextStyleHelper.instance.body14Bold2.copyWith(
                        color: appTheme.whiteCustom),
                  ),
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
          width: double.infinity,
          height: 56.h,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(28.h),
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

  Widget _buildForgotPassword() {
    return GestureDetector(
      onTap: () {
        Get.snackbar(
          'Info',
          'Функция восстановления пароля скоро будет доступна',
          backgroundColor: appTheme.colorFFF68D,
          colorText: appTheme.whiteCustom,
        );
      },
      child: Text(
        'Забыли пароль?',
        style: TextStyleHelper.instance.body14.copyWith(
          color: appTheme.whiteCustom.withOpacity(0.7),
        ),
      ),
    );
  }

  Widget _buildRegisterLink() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Нет аккаунта? ',
          style: TextStyleHelper.instance.body14.copyWith(
            color: appTheme.whiteCustom.withOpacity(0.7),
          ),
        ),
        GestureDetector(
          onTap: () => Get.offNamed(AppRoutes.registrationScreen),
          child: Text(
            'Зарегистрируйтесь',
            style: TextStyleHelper.instance.body14Bold2.copyWith(
              color: appTheme.colorFFF68D,
            ),
          ),
        ),
      ],
    );
  }
}