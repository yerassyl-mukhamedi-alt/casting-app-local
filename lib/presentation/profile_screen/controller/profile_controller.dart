import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/apiClient/api_client.dart';
import '../../../routes/app_routes.dart';
import '../../../core/localization/localization_service.dart';

class ProfileController extends GetxController {
  final ApiClient _apiClient = ApiClient();
  final LocalizationService _localizationService = Get.find<LocalizationService>();
  
  RxBool isLoggingOut = false.obs;
  
  // Language selection
  RxString selectedLanguage = 'Русский'.obs;
  final List<String> languages = ['Русский', 'English', 'O\'zbekcha'];
  
  @override
  void onInit() {
    super.onInit();
    _loadLanguagePreference();
    
    // Listen to language changes
    _localizationService.currentLanguage.listen((languageCode) {
      final languageName = _localizationService.languageNames[languageCode] ?? 'Русский';
      selectedLanguage.value = languageName;
    });
  }
  
  void _loadLanguagePreference() {
    final currentCode = _localizationService.languageCode;
    final languageName = _localizationService.languageNames[currentCode] ?? 'Русский';
    selectedLanguage.value = languageName;
  }
  
  void changeLanguage(String language) async {
    selectedLanguage.value = language;
    
    // Update localization service
    await _localizationService.changeLanguage(language);
    
    print('Language changed to: $language');
    
    Get.snackbar(
      tr('success'),
      '${tr('app_language')}: $language',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.green,
      colorText: Colors.white,
      duration: Duration(seconds: 2),
    );
  }

  Future<void> logout() async {
    try {
      isLoggingOut.value = true;
      
      // Clear the stored token
      await _apiClient.clearToken();
      
      // Navigate to login screen and clear navigation stack
      Get.offAllNamed(AppRoutes.loginScreen);
      
      // Show success message
      Get.snackbar(
        'Выход', 
        'Вы успешно вышли из системы',
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      print('Error during logout: $e');
      Get.snackbar(
        'Ошибка', 
        'Произошла ошибка при выходе',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoggingOut.value = false;
    }
  }
}