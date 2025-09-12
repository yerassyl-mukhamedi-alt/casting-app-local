import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import '../../../data/apiClient/api_client.dart';
import '../../../core/app_export.dart';

class PersonalInfoController extends GetxController {
  final ApiClient apiClient = Get.find<ApiClient>();
  
  // Form controllers
  late TextEditingController nameController;
  late TextEditingController nicknameController;
  late TextEditingController phoneController;
  late TextEditingController emailController;
  late TextEditingController countryController;
  late TextEditingController cityController;
  
  // Reactive variables
  RxString profileImagePath = ''.obs;
  RxBool isLoading = false.obs;
  
  // Image picker
  final ImagePicker _imagePicker = ImagePicker();

  @override
  void onInit() {
    super.onInit();
    _initializeControllers();
    _loadUserData();
  }

  void _initializeControllers() {
    nameController = TextEditingController();
    nicknameController = TextEditingController();
    phoneController = TextEditingController();
    emailController = TextEditingController();
    countryController = TextEditingController();
    cityController = TextEditingController();
  }

  void _loadUserData() {
    // Load user data from storage or API
    final userData = apiClient.getUserData();
    if (userData != null) {
      // Map from API response fields
      nameController.text = userData['fullName'] ?? '';
      nicknameController.text = userData['nickname'] ?? ''; // Not in API, but keep for UI
      phoneController.text = userData['phone'] ?? '';
      emailController.text = userData['email'] ?? '';
      
      // TODO: Load region/city names from regionId/cityId
      countryController.text = userData['country'] ?? 'Узбекистан';
      cityController.text = userData['city'] ?? 'Ташкент';
      
      profileImagePath.value = userData['avatarUrl'] ?? '';
      print('🔍 [PersonalInfo] Loaded avatar URL: ${profileImagePath.value}');
    } else {
      // Set default values
      countryController.text = 'Узбекистан';
      cityController.text = 'Ташкент';
    }
  }

  Future<void> pickProfileImage() async {
    try {
      // Show dialog to choose between camera and gallery
      final ImageSource? source = await Get.dialog<ImageSource>(
        AlertDialog(
          title: Text('Выберите источник'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: Icon(Icons.camera_alt),
                title: Text('Камера'),
                onTap: () => Get.back(result: ImageSource.camera),
              ),
              ListTile(
                leading: Icon(Icons.photo_library),
                title: Text('Галерея'),
                onTap: () => Get.back(result: ImageSource.gallery),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Get.back(),
              child: Text('Отмена'),
            ),
          ],
        ),
      );
      
      if (source != null) {
        final XFile? image = await _imagePicker.pickImage(
          source: source,
          maxWidth: 512,
          maxHeight: 512,
          imageQuality: 85,
        );
        
        if (image != null) {
          profileImagePath.value = image.path;
          print('✅ [PersonalInfo] Selected image path: ${image.path}');
        }
      }
    } catch (e) {
      print('Error picking image: $e');
      Get.snackbar(
        'Ошибка',
        'Не удалось выбрать изображение',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  Future<void> saveProfile() async {
    if (!_validateForm()) return;
    
    isLoading.value = true;
    try {
      // Build update data according to API spec
      final updateData = <String, dynamic>{};
      
      // Map fullName from name field
      if (nameController.text.trim().isNotEmpty) {
        updateData['fullName'] = nameController.text.trim();
      }
      
      // Add email if changed
      if (emailController.text.trim().isNotEmpty) {
        updateData['email'] = emailController.text.trim();
      }
      
      // Add phone if changed
      if (phoneController.text.trim().isNotEmpty) {
        updateData['phone'] = phoneController.text.trim();
      }
      
      // TODO: Add regionId and cityId mapping when we have the selection implemented
      // For now, we can store them as custom fields
      
      // Check if we need to include the image
      String? imagePath = null;
      if (profileImagePath.value.isNotEmpty && !profileImagePath.value.startsWith('http')) {
        imagePath = profileImagePath.value;
      }
      
      final result = await apiClient.updateProfile(updateData, imagePath);
      
      if (result['success'] == true) {
        // Update local user data
        apiClient.updateUserData(result['data']);
        
        Get.snackbar(
          'Успешно',
          'Профиль обновлен',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: appTheme.greenCustom,
          colorText: Colors.white,
        );
        
        Get.back();
      } else {
        Get.snackbar(
          'Ошибка',
          result['error'] ?? 'Не удалось обновить профиль',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      print('Error saving profile: $e');
      Get.snackbar(
        'Ошибка',
        'Произошла ошибка при сохранении',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  bool _validateForm() {
    if (nameController.text.trim().isEmpty) {
      Get.snackbar(
        'Ошибка',
        'Введите имя',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return false;
    }
    
    if (emailController.text.trim().isNotEmpty && 
        !GetUtils.isEmail(emailController.text.trim())) {
      Get.snackbar(
        'Ошибка',
        'Введите корректный email',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return false;
    }
    
    return true;
  }

  @override
  void onClose() {
    nameController.dispose();
    nicknameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    countryController.dispose();
    cityController.dispose();
    super.onClose();
  }
}