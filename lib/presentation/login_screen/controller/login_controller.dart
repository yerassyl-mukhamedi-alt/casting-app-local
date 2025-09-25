import 'package:flutter/material.dart';
import '../../../core/app_export.dart';
import '../../../data/apiClient/api_client.dart';
import '../../../data/models/country_model.dart';
import '../../../services/google_sign_in_service.dart';

class LoginController extends GetxController {
  late TextEditingController phoneController;
  late TextEditingController passwordController;

  final showPassword = false.obs;
  final canLogin = false.obs;
  final isLoading = false.obs;
  final selectedCountry = CountryModel.getDefault().obs;
  
  final apiClient = ApiClient();

  @override
  void onInit() {
    super.onInit();
    phoneController = TextEditingController();
    passwordController = TextEditingController();
  }

  @override
  void onClose() {
    phoneController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  void handleInputChange() {
    canLogin.value = phoneController.text.trim().isNotEmpty &&
        passwordController.text.trim().isNotEmpty;
  }

  void togglePasswordVisibility() {
    showPassword.value = !showPassword.value;
  }

  void onCountryChanged(CountryModel country) {
    selectedCountry.value = country;
    // Clear the phone number when country changes
    phoneController.clear();
    handleInputChange();
  }

  void handleLogin() async {
    if (!canLogin.value) return;

    if (!_validateInputs()) return;

    print('🔄 [LOGIN] Starting login process...');
    isLoading.value = true;

    try {
      // Format phone number with selected country dial code
      String phone = phoneController.text.trim();
      
      // Remove any existing country code prefix to avoid duplication
      String expectedDigits = _getExpectedPrefix();
      if (phone.startsWith(expectedDigits)) {
        phone = phone.substring(expectedDigits.length);
      }
      
      // Add the full dial code with +
      phone = '${selectedCountry.value.dialCode}$phone';

      print('🔄 [LOGIN] Formatted phone: $phone');
      print('🔄 [LOGIN] Country: ${selectedCountry.value.code}');

      final result = await apiClient.login(
        phone: phone,
        password: passwordController.text,
      );

      print('✅ [LOGIN] API Response: $result');

      if (result['success']) {
        print('✅ [LOGIN] Login successful, navigating to home...');
        Get.snackbar(
          'Success',
          'Login successful!',
          backgroundColor: appTheme.colorFFF68D,
          colorText: appTheme.whiteCustom,
        );

        // Navigate to home screen
        Get.offAllNamed(AppRoutes.homeScreen);
      } else {
        print('❌ [LOGIN] Login failed: ${result['error']}');
        Get.snackbar(
          'Error',
          result['error'] ?? 'Login failed',
          backgroundColor: appTheme.redCustom,
          colorText: appTheme.whiteCustom,
        );
      }
    } catch (e) {
      print('❌ [LOGIN] Exception: ${e.toString()}');
      Get.snackbar(
        'Error',
        'Network error occurred: ${e.toString()}',
        backgroundColor: appTheme.redCustom,
        colorText: appTheme.whiteCustom,
      );
    } finally {
      print('🔄 [LOGIN] Setting isLoading to false');
      isLoading.value = false;
    }
  }

  bool _validateInputs() {
    if (phoneController.text.trim().isEmpty) {
      Get.snackbar('Error', 'Please enter your phone number');
      return false;
    }

    if (passwordController.text.trim().isEmpty) {
      Get.snackbar('Error', 'Please enter your password');
      return false;
    }

    // Basic phone validation
    String phone = phoneController.text.trim();
    if (phone.length < 7) {
      Get.snackbar('Error', 'Please enter a valid phone number');
      return false;
    }

    return true;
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
    print('🔄 [LOGIN] Starting Google Sign-In...');
    isLoading.value = true;

    try {
      await GoogleSignInService.signInWithGoogle(
        Get.context!,
        isSignUp: false,
      );
    } catch (e) {
      print('❌ [LOGIN] Google Sign-In Error: $e');
    } finally {
      isLoading.value = false;
    }
  }
}