import 'package:flutter/material.dart';
import '../models/registration_model.dart';
import '../../../core/app_export.dart';
import '../../../data/apiClient/api_client.dart';
import '../../../data/models/country_model.dart';
import '../../../services/google_sign_in_service.dart';

class RegistrationController extends GetxController {
  late TextEditingController contactController;
  late TextEditingController passwordController;

  final registrationModel = Rx<RegistrationModel?>(null);
  final showPassword = false.obs;
  final termsAccepted = false.obs;
  final canRegister = false.obs;
  final isRegistering = false.obs;
  final selectedCountry = CountryModel.getDefault().obs;
  
  final apiClient = ApiClient();

  @override
  void onInit() {
    super.onInit();
    contactController = TextEditingController();
    passwordController = TextEditingController();
    registrationModel.value = RegistrationModel();
  }

  @override
  void onClose() {
    contactController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  void handleInputChange() {
    canRegister.value = contactController.text.trim().isNotEmpty &&
        passwordController.text.trim().isNotEmpty &&
        termsAccepted.value;
  }

  void togglePasswordVisibility() {
    showPassword.value = !showPassword.value;
  }

  void onCountryChanged(CountryModel country) {
    selectedCountry.value = country;
    // Clear the phone number when country changes
    contactController.clear();
    handleInputChange();
  }

  void toggleTermsAcceptance() {
    termsAccepted.value = !termsAccepted.value;
    handleInputChange();
  }

  void handleRegistration() async {
    if (!canRegister.value) return;

    if (!_validateInputs()) return;

    isRegistering.value = true;

    try {
      // Format phone number with selected country dial code
      String phone = contactController.text.trim();
      
      // Remove any existing country code prefix to avoid duplication
      String expectedDigits = _getExpectedPrefix();
      if (phone.startsWith(expectedDigits)) {
        phone = phone.substring(expectedDigits.length);
      }
      
      // Add the full dial code with +
      phone = '${selectedCountry.value.dialCode}$phone';

      final result = await apiClient.register(
        phone: phone,
        password: passwordController.text,
        countryCode: selectedCountry.value.code,
      );

      if (result['success']) {
        Get.snackbar(
          'Success',
          'Registration successful! Please login with your credentials.',
          backgroundColor: appTheme.colorFFF68D,
          colorText: appTheme.whiteCustom,
        );

        // Navigate directly to login page (OTP verification disabled)
        Get.offAllNamed(AppRoutes.loginScreen);
        
        _clearForm();
      } else {
        Get.snackbar(
          'Error',
          result['error'] ?? 'Registration failed',
          backgroundColor: appTheme.redCustom,
          colorText: appTheme.whiteCustom,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Network error occurred',
        backgroundColor: appTheme.redCustom,
        colorText: appTheme.whiteCustom,
      );
    } finally {
      isRegistering.value = false;
    }
  }

  bool _validateInputs() {
    if (contactController.text.trim().isEmpty) {
      Get.snackbar('Ошибка', 'Пожалуйста, введите номер телефона');
      return false;
    }

    if (passwordController.text.trim().isEmpty) {
      Get.snackbar('Ошибка', 'Пожалуйста, создайте пароль');
      return false;
    }

    if (!termsAccepted.value) {
      Get.snackbar(
          'Ошибка', 'Пожалуйста, согласитесь с условиями использования');
      return false;
    }

    return true;
  }

  void _clearForm() {
    contactController.clear();
    passwordController.clear();
    termsAccepted.value = false;
    canRegister.value = false;
  }

  String _getExpectedPrefix() {
    switch (selectedCountry.value.code) {
      case 'KZ':
        return '7';
      case 'UZ':
        return '998';
      case 'RU':
        return '7';
      case 'KG':
        return '996';
      default:
        return '7';
    }
  }

  void handleGoogleSignIn() async {
    print('🔄 [REGISTRATION] Starting Google Sign-In/Sign-Up...');
    isRegistering.value = true;

    try {
      // The backend automatically handles both login and registration
      // If user exists → logs them in
      // If user doesn't exist → creates account and logs them in
      await GoogleSignInService.signInWithGoogle(
        Get.context!,
        isSignUp: true, // Just for frontend context, backend handles both cases
      );
    } catch (e) {
      print('❌ [REGISTRATION] Google Sign-In/Sign-Up Error: $e');
    } finally {
      isRegistering.value = false;
    }
  }
}
