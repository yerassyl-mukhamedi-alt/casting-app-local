import 'dart:math';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';

import '../../../core/app_export.dart';
import '../../../data/apiClient/api_client.dart';

class PropsRegistrationController extends GetxController {
  final ApiClient _apiClient = Get.find<ApiClient>();
  
  // Category data
  String categoryId = '';
  String categoryName = '';
  
  // Form Controllers
  TextEditingController companyNameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController locationController = TextEditingController();
  TextEditingController instagramController = TextEditingController();
  TextEditingController tiktokController = TextEditingController();
  TextEditingController propNameController = TextEditingController();
  TextEditingController propTypeController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  TextEditingController conditionController = TextEditingController();
  TextEditingController sizeController = TextEditingController();
  TextEditingController colorMaterialController = TextEditingController();
  TextEditingController eraStyleController = TextEditingController();
  TextEditingController quantityController = TextEditingController();
  TextEditingController priceController = TextEditingController();
  TextEditingController additionalInfoController = TextEditingController();

  // Observable variables
  RxBool isLoading = false.obs;
  RxBool isLoadingCategoryData = false.obs;
  RxList<PlatformFile> selectedFiles = <PlatformFile>[].obs;
  
  // Category data
  RxList<Map<String, dynamic>> subcategories = <Map<String, dynamic>>[].obs;
  RxList<Map<String, dynamic>> serviceGroups = <Map<String, dynamic>>[].obs;
  RxString selectedSubcategoryId = ''.obs;
  RxString selectedServiceGroupId = ''.obs;

  @override
  void onInit() {
    super.onInit();
    
    // Get category data from navigation arguments
    final arguments = Get.arguments;
    if (arguments != null) {
      categoryId = arguments['categoryId'] ?? '';
      categoryName = arguments['categoryName'] ?? '';
    }
    
    // Ensure we have a valid category ID - this should come from the service selection
    if (categoryId.isEmpty) {
      print('⚠️ [PropsRegistration] No categoryId provided from navigation arguments');
      // Don't set a fake default - this will help identify the real issue
    } else {
      // Fetch subcategories and service groups
      fetchCategoryDetails();
    }
    
    print('🏷️ [PropsRegistration] Using categoryId: $categoryId, categoryName: $categoryName');
  }
  
  Future<void> fetchCategoryDetails() async {
    try {
      isLoadingCategoryData.value = true;
      
      print('🔄 [PropsRegistration] Fetching category details for: $categoryId');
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
          
          print('✅ [PropsRegistration] Loaded ${subcategories.length} subcategories');
        }
      }
    } catch (e) {
      print('❌ [PropsRegistration] Error fetching category details: $e');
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
    selectedSubcategoryId.value = subcategoryId ?? '';
    selectedServiceGroupId.value = ''; // Reset service group
    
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
          'name': _getTranslatedName(group),
        }).toList();
        
        print('✅ [PropsRegistration] Loaded ${serviceGroups.length} service groups');
      } else {
        serviceGroups.value = [];
      }
    } else {
      serviceGroups.value = [];
    }
  }
  
  void onServiceGroupChanged(String? serviceGroupId) {
    selectedServiceGroupId.value = serviceGroupId ?? '';
  }

  void autofillDebugData() {
    final random = Random();
    
    // Random data arrays
    final companyNames = ['РеквизитПро', 'ПропСервис', 'КиноРеквизит', 'СтудияПропс', 'ФильмРент', 'ПрофиПропс', 'РеквизитСтарс'];
    final companyNamesEng = ['PropsPro', 'PropService', 'CinemaProps', 'StudioProps', 'FilmRent', 'ProfiProps', 'PropsStars'];
    final cities = ['Ташкент', 'Самарканд', 'Бухара', 'Андижан', 'Наманган', 'Фергана', 'Нукус', 'Карши', 'Термез', 'Коканд'];
    final defaultSubcategories = ['Мебель и декор', 'Техника и электроника', 'Одежда и аксессуары', 'Транспорт и механизмы', 'Книги и документы'];
    final defaultServiceGroups = ['Винтажные предметы', 'Современные аксессуары', 'Исторические артефакты', 'Театральный реквизит', 'Кинореквизит'];
    final propNames = ['Винтажный стул', 'Старинная лампа', 'Ретро телефон', 'Антикварная ваза', 'Классическая картина', 'Деревянный сундук', 'Кожаное кресло'];
    final propTypes = ['Мебель', 'Освещение', 'Декор', 'Техника', 'Посуда', 'Текстиль', 'Антиквариат'];
    final descriptions = ['Красивый винтажный предмет в отличном состоянии', 'Идеально подходит для исторических съемок', 'Качественный реквизит с богатой историей', 'Уникальный предмет для особых проектов'];
    final conditions = ['Отличное', 'Хорошее', 'Удовлетворительное', 'Новое'];
    final sizes = ['Маленький (до 50см)', 'Средний (50-100см)', 'Большой (100-200см)', 'Очень большой (200см+)'];
    final colorsMaterials = ['Дерево коричневое', 'Металл серебристый', 'Кожа черная', 'Ткань красная', 'Пластик белый', 'Стекло прозрачное'];
    final eraStyles = ['1920-е', '1950-е', '1980-е', 'Викторианский', 'Модерн', 'Классический', 'Современный'];
    final quantities = ['1', '2', '3', '5', '10'];
    
    // Fill form fields
    final companyIndex = random.nextInt(companyNames.length);
    companyNameController.text = companyNames[companyIndex];
    phoneController.text = '+998${90 + random.nextInt(9)}${random.nextInt(9000000) + 1000000}';
    emailController.text = '${companyNamesEng[companyIndex].toLowerCase()}@example.com';
    locationController.text = cities[random.nextInt(cities.length)];
    instagramController.text = '@${companyNamesEng[companyIndex].toLowerCase()}';
    tiktokController.text = '@${companyNamesEng[companyIndex].toLowerCase()}_tiktok';
    
    // Category info - select from actual loaded subcategories if available
    if (subcategories.isNotEmpty) {
      final randomSubcat = subcategories[random.nextInt(subcategories.length)];
      final subcatId = randomSubcat['id'];
      if (subcatId != null) {
        onSubcategoryChanged(subcatId.toString());
      }
      
      // Wait a bit for service groups to load, then select one
      Future.delayed(Duration(milliseconds: 500), () {
        if (serviceGroups.isNotEmpty) {
          final randomGroup = serviceGroups[random.nextInt(serviceGroups.length)];
          final groupId = randomGroup['id'];
          if (groupId != null) {
            onServiceGroupChanged(groupId.toString());
          }
        }
      });
    }
    
    // Props info
    propNameController.text = propNames[random.nextInt(propNames.length)];
    propTypeController.text = propTypes[random.nextInt(propTypes.length)];
    descriptionController.text = descriptions[random.nextInt(descriptions.length)];
    conditionController.text = conditions[random.nextInt(conditions.length)];
    sizeController.text = sizes[random.nextInt(sizes.length)];
    colorMaterialController.text = colorsMaterials[random.nextInt(colorsMaterials.length)];
    eraStyleController.text = eraStyles[random.nextInt(eraStyles.length)];
    quantityController.text = quantities[random.nextInt(quantities.length)];
    priceController.text = '${(random.nextInt(500) + 100) * 100}';
    additionalInfoController.text = 'Профессиональный реквизит для съемок';
    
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
    locationController.dispose();
    instagramController.dispose();
    tiktokController.dispose();
    propNameController.dispose();
    propTypeController.dispose();
    descriptionController.dispose();
    conditionController.dispose();
    sizeController.dispose();
    colorMaterialController.dispose();
    eraStyleController.dispose();
    quantityController.dispose();
    priceController.dispose();
    additionalInfoController.dispose();
    super.onClose();
  }

  // Form handlers
  void onCompanyNameChanged(String value) {}
  void onPhoneChanged(String value) {}
  void onEmailChanged(String value) {}
  void onLocationChanged(String value) {}
  void onInstagramChanged(String value) {}
  void onTiktokChanged(String value) {}
  void onPropNameChanged(String value) {}
  void onPropTypeChanged(String value) {}
  void onDescriptionChanged(String value) {}
  void onConditionChanged(String value) {}
  void onSizeChanged(String value) {}
  void onColorMaterialChanged(String value) {}
  void onEraStyleChanged(String value) {}
  void onQuantityChanged(String value) {}
  void onPriceChanged(String value) {}
  void onAdditionalInfoChanged(String value) {}

  void onPhotoSelected(List<PlatformFile> files) {
    selectedFiles.value = files;
  }

  void onSubmitPressed() {
    if (_validateForm()) {
      isLoading.value = true;
      _submitForm();
    }
  }

  bool _validateForm() {
    if (categoryId.isEmpty) {
      Get.snackbar('Ошибка', 'Категория не определена. Попробуйте еще раз через меню выбора услуг.');
      return false;
    }

    if (companyNameController.text.isEmpty) {
      Get.snackbar('Ошибка', 'Введите имя/название компании');
      return false;
    }

    if (phoneController.text.isEmpty) {
      Get.snackbar('Ошибка', 'Введите номер телефона');
      return false;
    }

    if (emailController.text.isEmpty) {
      Get.snackbar('Ошибка', 'Введите электронную почту');
      return false;
    }

    // Note: Subcategory and service group are optional for now since we don't have 
    // proper integration with the backend category API yet

    if (propNameController.text.isEmpty) {
      Get.snackbar('Ошибка', 'Введите название реквизита');
      return false;
    }

    if (propTypeController.text.isEmpty) {
      Get.snackbar('Ошибка', 'Введите тип/категорию реквизита');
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

      // Prepare service data
      print('🔍 [Props] Category ID before submission: "$categoryId"');
      print('🔍 [Props] Category Name: "$categoryName"');
      
      final serviceData = {
        // Basic Service Info (required)
        "title": "${propNameController.text.trim()} - ${propTypeController.text.trim()}",
        "description": descriptionController.text.trim().isNotEmpty 
            ? descriptionController.text.trim() 
            : "Профессиональные реквизиты для съемок",
        "price": int.tryParse(priceController.text.replaceAll(RegExp(r'[^\d]'), '')) ?? 10000,
        "address": locationController.text.trim(),
        
        // Category IDs (required) - use the real IDs from dropdowns
        "categoryId": categoryId.isNotEmpty ? categoryId : null,
        "subcategoryId": selectedSubcategoryId.value.isNotEmpty ? selectedSubcategoryId.value : null,
        "serviceGroupId": selectedServiceGroupId.value.isNotEmpty ? selectedServiceGroupId.value : null,
        
        // Company Information
        "companyName": companyNameController.text.trim(),
        "phoneNumber": phoneController.text.trim(),
        "email": emailController.text.trim(),
        "city": locationController.text.trim(),
        
        // Social Media
        "instagram": instagramController.text.trim(),
        "tiktok": tiktokController.text.trim(),
        
        // Props Information
        "propName": propNameController.text.trim(),
        "propType": propTypeController.text.trim(),
        "condition": conditionController.text.trim(),
        "size": sizeController.text.trim(),
        "colorMaterial": colorMaterialController.text.trim(),
        "eraStyle": eraStyleController.text.trim(),
        "quantity": quantityController.text.trim(),
        "additionalInfo": additionalInfoController.text.trim(),
        
        // Additional fields for compatibility
        "firstName": companyNameController.text.trim().split(' ').first,
        "lastName": companyNameController.text.trim().split(' ').last,
        "gender": "other",
        "birthDate": "01.01.2000",
        "aboutMe": "${propNameController.text.trim()} - ${descriptionController.text.trim()}",
      };

      print('📤 [Submit] Props service data: $serviceData');

      // Convert selected files to File objects for API call
      List<File> imageFiles = [];
      for (var platformFile in selectedFiles) {
        if (platformFile.path != null) {
          imageFiles.add(File(platformFile.path!));
        }
      }

      print('📤 [Submit] Converting ${selectedFiles.length} props photos to ${imageFiles.length} files');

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
          'Услуга реквизитов успешно создана!',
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
    } finally {
      isLoading.value = false;
    }
  }
}