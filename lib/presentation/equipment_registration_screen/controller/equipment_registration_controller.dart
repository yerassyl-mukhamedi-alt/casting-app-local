import 'dart:math';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import '../../../widgets/custom_dropdown.dart';
import '../models/equipment_registration_model.dart';
import '../../../core/app_export.dart';
import '../../../data/apiClient/api_client.dart';

class EquipmentRegistrationController extends GetxController {
  final ApiClient _apiClient = Get.find<ApiClient>();
  
  // Category data
  String categoryId = '';
  String categoryName = '';
  RxList<Map<String, dynamic>> subcategories = <Map<String, dynamic>>[].obs;
  RxList<Map<String, dynamic>> serviceGroups = <Map<String, dynamic>>[].obs;
  Rx<String?> selectedSubcategoryId = Rx<String?>(null);
  Rx<String?> selectedServiceGroupId = Rx<String?>(null);
  RxBool isLoadingCategoryData = false.obs;
  // Form controllers
  TextEditingController companyNameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController instagramController = TextEditingController();
  TextEditingController tiktokController = TextEditingController();
  TextEditingController equipmentNameController = TextEditingController();
  TextEditingController shortDescriptionController = TextEditingController();
  TextEditingController technicalSpecsController = TextEditingController();
  TextEditingController costPerShiftController = TextEditingController();

  // Observable variables
  RxString selectedCategory = ''.obs;
  RxList<PlatformFile> selectedFiles = <PlatformFile>[].obs;
  RxBool isLoading = false.obs;

  // Model instance
  Rx<EquipmentRegistrationModel> equipmentModel =
      EquipmentRegistrationModel().obs;

  // Category options
  RxList<CustomDropdownItem<String>> categoryOptions = <CustomDropdownItem<String>>[
    CustomDropdownItem(value: 'cameras', text: 'Камеры'),
    CustomDropdownItem(value: 'lighting', text: 'Освещение'),
    CustomDropdownItem(value: 'audio', text: 'Звуковое оборудование'),
    CustomDropdownItem(value: 'accessories', text: 'Аксессуары'),
    CustomDropdownItem(value: 'other', text: 'Другое'),
  ].obs;

  @override
  void onInit() {
    super.onInit();
    
    // Get category data from navigation arguments
    final arguments = Get.arguments;
    if (arguments != null) {
      categoryId = arguments['categoryId'] ?? '';
      categoryName = arguments['categoryName'] ?? '';
    }
    
    equipmentModel.value = EquipmentRegistrationModel();
    if (categoryId.isNotEmpty) {
      fetchCategoryDetails();
    }
  }
  
  Future<void> fetchCategoryDetails() async {
    try {
      isLoadingCategoryData.value = true;
      
      print('🔄 [EquipmentRegistration] Fetching category details for: $categoryId');
      final response = await _apiClient.getCategoryDetails(categoryId);
      
      if (response['success'] == true) {
        final data = response['data'];
        
        // Extract subcategories
        if (data['subcategories'] != null) {
          final List<dynamic> subcategoriesData = data['subcategories'];
          subcategories.value = subcategoriesData.map((subcat) => {
            'id': subcat['id'],
            'name': _getTranslatedName(subcat),
            'serviceGroups': subcat['serviceGroups'] ?? []
          }).toList();
          
          print('✅ [EquipmentRegistration] Loaded ${subcategories.length} subcategories');
        }
      }
    } catch (e) {
      print('❌ [EquipmentRegistration] Error fetching category details: $e');
    } finally {
      isLoadingCategoryData.value = false;
    }
  }
  
  String _getTranslatedName(Map<String, dynamic> item) {
    if (item['translations'] != null && item['translations']['ru'] != null) {
      return item['translations']['ru'];
    }
    return item['name'] ?? 'Unknown';
  }
  
  void onSubcategoryChanged(String? subcategoryId) {
    selectedSubcategoryId.value = subcategoryId;
    selectedServiceGroupId.value = null; // Reset service group
    
    if (subcategoryId != null) {
      // Find subcategory and extract its service groups
      final subcategory = subcategories.firstWhere(
        (subcat) => subcat['id'] == subcategoryId,
        orElse: () => {},
      );
      
      if (subcategory['serviceGroups'] != null) {
        final List<dynamic> serviceGroupsData = subcategory['serviceGroups'];
        serviceGroups.value = serviceGroupsData.map((group) => {
          'id': group['id'],
          'name': _getServiceGroupDisplayName(group),
        }).toList();
        
        print('✅ [EquipmentRegistration] Loaded ${serviceGroups.length} service groups for subcategory');
      } else {
        serviceGroups.value = [];
      }
    } else {
      serviceGroups.value = [];
    }
  }
  
  String _getServiceGroupDisplayName(Map<String, dynamic> group) {
    final String fullName = _getTranslatedName(group);
    // Split by hyphen and take the last part
    final parts = fullName.split('-');
    return parts.last.trim();
  }

  void autofillDebugData() {
    final random = Random();
    
    // Random data arrays
    final companyNames = ['ТехноВизион', 'КинематографСервис', 'ПроФильм Студия', 'МедиаТех', 'СтудияПлюс', 'КиноОборудование', 'ВизуалПродакшн'];
    final cities = ['Ташкент', 'Самарканд', 'Бухара', 'Андижан', 'Наманган', 'Фергана', 'Нукус', 'Карши', 'Термез', 'Коканд'];
    final equipmentNames = ['Sony FX6', 'Canon C70', 'RED Komodo', 'Arri Alexa Mini', 'Blackmagic URSA', 'Panasonic GH6', 'Sigma fp'];
    final descriptions = ['Профессиональная камера для кино', 'Высококачественное освещение', 'Студийное оборудование премиум класса', 'Портативная система записи'];
    final specs = ['4K 60fps, LOG recording', 'LED панель 5600K', 'Полнокадровая матрица', 'XLR входы, 32-bit float'];
    
    // Fill form fields
    companyNameController.text = companyNames[random.nextInt(companyNames.length)];
    phoneController.text = '+998${90 + random.nextInt(9)}${random.nextInt(9000000) + 1000000}';
    emailController.text = '${companyNameController.text.toLowerCase().replaceAll(' ', '')}@example.com';
    cityController.text = cities[random.nextInt(cities.length)];
    instagramController.text = '@${companyNameController.text.toLowerCase().replaceAll(' ', '_')}';
    tiktokController.text = '@${companyNameController.text.toLowerCase().replaceAll(' ', '_')}_tiktok';
    
    // Equipment info
    equipmentNameController.text = equipmentNames[random.nextInt(equipmentNames.length)];
    shortDescriptionController.text = descriptions[random.nextInt(descriptions.length)];
    technicalSpecsController.text = specs[random.nextInt(specs.length)];
    costPerShiftController.text = '${(random.nextInt(500) + 100) * 1000}';
    
    // Set random category
    final randomCategory = categoryOptions[random.nextInt(categoryOptions.length)].value;
    onCategoryChanged(randomCategory);
    
    Get.snackbar(
      'Debug',
      'Форма заполнена тестовыми данными',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.orange[600],
      colorText: Colors.white,
      duration: Duration(seconds: 2),
    );
  }

  @override
  void onClose() {
    companyNameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    cityController.dispose();
    instagramController.dispose();
    tiktokController.dispose();
    equipmentNameController.dispose();
    shortDescriptionController.dispose();
    technicalSpecsController.dispose();
    costPerShiftController.dispose();
    super.onClose();
  }

  void onCompanyNameChanged(String value) {
    equipmentModel.value.companyName?.value = value;
  }

  void onPhoneChanged(String value) {
    equipmentModel.value.phoneNumber?.value = value;
  }

  void onEmailChanged(String value) {
    equipmentModel.value.email?.value = value;
  }

  void onCityChanged(String value) {
    equipmentModel.value.city?.value = value;
  }

  void onInstagramChanged(String value) {
    equipmentModel.value.instagram?.value = value;
  }

  void onTiktokChanged(String value) {
    equipmentModel.value.tiktok?.value = value;
  }

  void onCategoryChanged(String? value) {
    selectedCategory.value = value ?? '';
    equipmentModel.value.category?.value = value ?? '';
  }

  void onEquipmentNameChanged(String value) {
    equipmentModel.value.equipmentName?.value = value;
  }

  void onShortDescriptionChanged(String value) {
    equipmentModel.value.shortDescription?.value = value;
  }

  void onTechnicalSpecsChanged(String value) {
    equipmentModel.value.technicalSpecs?.value = value;
  }

  void onCostPerShiftChanged(String value) {
    equipmentModel.value.costPerShift?.value = value;
  }

  void onEquipmentPhotoSelected(List<PlatformFile> files) {
    selectedFiles.value = files;
    if (files.isNotEmpty) {
      equipmentModel.value.equipmentPhoto?.value = files.first.name;
    }
  }

  void onSubmitPressed() {
    if (_validateForm()) {
      _submitForm();
    }
  }

  bool _validateForm() {
    if (selectedSubcategoryId.value == null || selectedSubcategoryId.value!.isEmpty) {
      Get.snackbar(
        'Ошибка',
        'Выберите подкатегорию',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: appTheme.redCustom,
        colorText: appTheme.whiteCustom,
      );
      return false;
    }
    
    if (selectedServiceGroupId.value == null || selectedServiceGroupId.value!.isEmpty) {
      Get.snackbar(
        'Ошибка',
        'Выберите группу услуг',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: appTheme.redCustom,
        colorText: appTheme.whiteCustom,
      );
      return false;
    }
    
    if (companyNameController.text.isEmpty) {
      Get.snackbar(
        'Ошибка',
        'Пожалуйста, введите имя/название компании',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: appTheme.redCustom,
        colorText: appTheme.whiteCustom,
      );
      return false;
    }

    if (phoneController.text.isEmpty) {
      Get.snackbar(
        'Ошибка',
        'Пожалуйста, введите номер телефона',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: appTheme.redCustom,
        colorText: appTheme.whiteCustom,
      );
      return false;
    }

    if (emailController.text.isEmpty) {
      Get.snackbar(
        'Ошибка',
        'Пожалуйста, введите электронную почту',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: appTheme.redCustom,
        colorText: appTheme.whiteCustom,
      );
      return false;
    }

    if (cityController.text.isEmpty) {
      Get.snackbar(
        'Ошибка',
        'Пожалуйста, введите город/район',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: appTheme.redCustom,
        colorText: appTheme.whiteCustom,
      );
      return false;
    }

    if (selectedCategory.value.isEmpty) {
      Get.snackbar(
        'Ошибка',
        'Пожалуйста, выберите категорию',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: appTheme.redCustom,
        colorText: appTheme.whiteCustom,
      );
      return false;
    }

    if (equipmentNameController.text.isEmpty) {
      Get.snackbar(
        'Ошибка',
        'Пожалуйста, введите название оборудования',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: appTheme.redCustom,
        colorText: appTheme.whiteCustom,
      );
      return false;
    }

    return true;
  }

  void _submitForm() async {
    try {
      // Show loading
      Get.dialog(
        Center(child: CircularProgressIndicator()),
        barrierDismissible: false,
      );

      // Prepare service data according to API structure
      final serviceData = {
        // Basic Service Info (required)
        "title": "${companyNameController.text.trim()} - ${equipmentNameController.text.trim()}",
        "description": shortDescriptionController.text.trim().isNotEmpty 
            ? shortDescriptionController.text.trim() 
            : "Аренда профессионального оборудования",
        "price": int.tryParse(costPerShiftController.text.replaceAll(RegExp(r'[^\d]'), '')) ?? 50000,
        "address": cityController.text.trim(),
        
        // Category IDs (required) - now dynamically selected
        "categoryId": categoryId.isNotEmpty ? categoryId : "e0bb2c8d-aca9-4f6f-b5f5-15c45f6e9c4f", // Equipment rental category
        "subcategoryId": selectedSubcategoryId.value ?? "14e0d7aa-ca39-481c-af81-eba8f4a62d06",
        "serviceGroupId": selectedServiceGroupId.value ?? "d840cb0c-b5d0-424a-8bb3-f296df472168",
        
        // Company Information
        "companyName": companyNameController.text.trim(),
        "phoneNumber": phoneController.text.trim(),
        "email": emailController.text.trim(),
        "city": cityController.text.trim(),
        
        // Social Media
        "instagram": instagramController.text.trim(),
        "tiktok": tiktokController.text.trim(),
        
        // Equipment Information
        "equipmentCategory": selectedCategory.value,
        "equipmentName": equipmentNameController.text.trim(),
        "shortDescription": shortDescriptionController.text.trim(),
        "technicalSpecs": technicalSpecsController.text.trim(),
        "costPerShift": costPerShiftController.text.trim(),
        
        // Additional fields for compatibility
        "firstName": companyNameController.text.trim().split(' ').first,
        "lastName": companyNameController.text.trim().split(' ').last,
        "gender": "other", // Not applicable for equipment
        "birthDate": "01.01.2000", // Default value
        "aboutMe": "${shortDescriptionController.text.trim()} - ${technicalSpecsController.text.trim()}",
      };

      print('📤 [Submit] Equipment service data: $serviceData');

      // Convert selected files to File objects for API call
      List<File> imageFiles = [];
      for (var platformFile in selectedFiles) {
        if (platformFile.path != null) {
          imageFiles.add(File(platformFile.path!));
        }
      }

      print('📤 [Submit] Converting ${selectedFiles.length} equipment photos to ${imageFiles.length} files');

      // Call API with images
      final result = await _apiClient.createServiceWithImages(
        serviceData: serviceData,
        images: imageFiles,
      );

      // Close loading dialog
      Get.back();

      if (result['success'] == true) {
        Get.snackbar(
          'Успех',
          'Услуга аренды техники успешно создана!',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: appTheme.colorFFF78D,
          colorText: appTheme.whiteCustom,
          duration: Duration(seconds: 3),
        );
        
        // Navigate to main page after success
        Get.offAllNamed(AppRoutes.mainPageScreen);
      } else {
        Get.snackbar(
          'Ошибка',
          result['error'] ?? 'Не удалось создать услугу',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
          duration: Duration(seconds: 5),
        );
      }
    } catch (e) {
      // Close loading dialog if still open
      if (Get.isDialogOpen == true) {
        Get.back();
      }
      
      Get.snackbar(
        'Ошибка',
        'Произошла ошибка: ${e.toString()}',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
        duration: Duration(seconds: 5),
      );
    }
  }
}
