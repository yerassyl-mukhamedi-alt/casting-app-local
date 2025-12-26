import 'dart:math';
import 'dart:io';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import 'package:file_picker/file_picker.dart';

import '../models/animal_registration_model.dart';

import '../../../widgets/custom_dropdown.dart';

import '../../../core/app_export.dart';
import '../../../data/apiClient/api_client.dart';

class AnimalRegistrationController extends GetxController {
  final ApiClient _apiClient = Get.find<ApiClient>();
  
  // Category data
  String categoryId = '';
  String categoryName = '';
  RxList<Map<String, dynamic>> subcategories = <Map<String, dynamic>>[].obs;
  RxList<Map<String, dynamic>> serviceGroups = <Map<String, dynamic>>[].obs;
  Rx<String?> selectedSubcategoryId = Rx<String?>(null);
  Rx<String?> selectedServiceGroupId = Rx<String?>(null);
  RxBool isLoadingCategoryData = false.obs;
  // Model
  Rx<AnimalRegistrationModel> animalRegistrationModel =
      AnimalRegistrationModel().obs;

  // Form Controllers
  TextEditingController companyNameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController locationController = TextEditingController();
  TextEditingController instagramController = TextEditingController();
  TextEditingController tiktokController = TextEditingController();
  TextEditingController animalTypeController = TextEditingController();
  TextEditingController breedController = TextEditingController();
  TextEditingController ageGenderController = TextEditingController();
  TextEditingController sizeWeightController = TextEditingController();
  TextEditingController colorController = TextEditingController();
  TextEditingController filmingExperienceController = TextEditingController();
  TextEditingController additionalInfoController = TextEditingController();
  TextEditingController priceController = TextEditingController();

  // Observable variables
  RxBool isLoading = false.obs;
  RxString selectedCategory = ''.obs;
  RxList<PlatformFile> selectedFiles = <PlatformFile>[].obs;

  // City dropdown variables
  Rx<String> selectedCityId = ''.obs;
  Rx<String> selectedCityName = ''.obs;
  RxList<Map<String, dynamic>> cities = <Map<String, dynamic>>[].obs;
  RxBool isLoadingCities = false.obs;

  // Dropdown items
  List<CustomDropdownItem<String>> animalCategories = [
    CustomDropdownItem(value: 'dog', text: 'Собака'),
    CustomDropdownItem(value: 'cat', text: 'Кошка'),
    CustomDropdownItem(value: 'bird', text: 'Птица'),
    CustomDropdownItem(value: 'exotic', text: 'Экзотическое животное'),
    CustomDropdownItem(value: 'farm', text: 'Сельскохозяйственное животное'),
  ];

  @override
  void onInit() {
    super.onInit();
    animalRegistrationModel.value = AnimalRegistrationModel();
    
    // Get category data from navigation arguments
    final arguments = Get.arguments;
    if (arguments != null) {
      categoryId = arguments['categoryId'] ?? '';
      categoryName = arguments['categoryName'] ?? '';
    }
    
    // If no categoryId, use a default one for animals
    if (categoryId.isEmpty) {
      categoryId = 'f7c8b2e4-3a6d-4e9f-b2c7-8d5e9a1b3c6f'; // Default animals category
      categoryName = 'Животные';
    }
    
    // Load cities and fetch category details
    loadCities();
    fetchCategoryDetails();
  }
  
  Future<void> fetchCategoryDetails() async {
    try {
      isLoadingCategoryData.value = true;
      
      print('🔄 [AnimalRegistration] Fetching category details for: $categoryId');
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
          
          print('✅ [AnimalRegistration] Loaded ${subcategories.length} subcategories');
        }
      } else {
        // Use default subcategories if API fails
        _setDefaultSubcategories();
      }
    } catch (e) {
      print('❌ [AnimalRegistration] Error fetching category details: $e');
      // Use default subcategories on error
      _setDefaultSubcategories();
    } finally {
      isLoadingCategoryData.value = false;
    }
  }
  
  void _setDefaultSubcategories() {
    print('📦 [AnimalRegistration] Using default subcategories');
    subcategories.value = [
      {
        'id': 'default-pets',
        'name': 'Домашние животные',
        'serviceGroups': [
          {'id': 'sg-dogs', 'name': 'Собаки'},
          {'id': 'sg-cats', 'name': 'Кошки'},
          {'id': 'sg-birds', 'name': 'Птицы'},
        ]
      },
      {
        'id': 'default-exotic',
        'name': 'Экзотические животные',
        'serviceGroups': [
          {'id': 'sg-reptiles', 'name': 'Рептилии'},
          {'id': 'sg-rodents', 'name': 'Грызуны'},
        ]
      },
      {
        'id': 'default-farm',
        'name': 'Сельскохозяйственные животные',
        'serviceGroups': [
          {'id': 'sg-horses', 'name': 'Лошади'},
          {'id': 'sg-cattle', 'name': 'Крупный рогатый скот'},
        ]
      }
    ];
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
        
        print('✅ [AnimalRegistration] Loaded ${serviceGroups.length} service groups for subcategory');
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
  
  void onServiceGroupChanged(String? serviceGroupId) {
    selectedServiceGroupId.value = serviceGroupId;
  }

  Future<void> loadCities() async {
    try {
      isLoadingCities.value = true;
      final result = await _apiClient.getRegions(country: 'KZ');
      
      if (result['success'] == true) {
        final data = result['data'];
        print('📍 [Cities] Raw data type: ${data.runtimeType}');
        
        List<Map<String, dynamic>> allCities = [];
        
        if (data is List) {
          // Extract cities from each region
          for (var region in data) {
            if (region['cities'] != null && region['cities'] is List) {
              for (var city in region['cities']) {
                // Get city name from translations
                String cityName = 'Unknown';
                if (city['translations'] != null && city['translations'] is List && 
                    (city['translations'] as List).isNotEmpty) {
                  cityName = city['translations'][0]['name'] ?? 'Unknown';
                }
                
                allCities.add({
                  'id': city['id'],
                  'name': cityName,
                });
              }
            }
          }
          
          // Sort cities to put Tashkent and Samarkand at the top
          allCities.sort((a, b) {
            // Priority cities
            if (a['name'].contains('Ташкент')) return -1;
            if (b['name'].contains('Ташкент')) return 1;
            if (a['name'].contains('Самарканд')) return -1;
            if (b['name'].contains('Самарканд')) return 1;
            // Rest alphabetically
            return a['name'].compareTo(b['name']);
          });
          
          cities.value = allCities;
          print('📍 [Cities] Loaded ${cities.length} cities from API');
        } else {
          print('⚠️ [Cities] Unexpected data format');
          cities.value = [];
        }
      } else {
        print('⚠️ [Cities] API returned error: ${result['error']}');
        cities.value = [];
      }
    } catch (e) {
      print('❌ [Cities] Error loading cities: $e');
      cities.value = [];
    } finally {
      isLoadingCities.value = false;
    }
  }

  void selectCity(String cityId, String cityName) {
    selectedCityId.value = cityId;
    selectedCityName.value = cityName;
    locationController.text = cityName;
  }


  @override
  void onClose() {
    companyNameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    locationController.dispose();
    instagramController.dispose();
    tiktokController.dispose();
    animalTypeController.dispose();
    breedController.dispose();
    ageGenderController.dispose();
    sizeWeightController.dispose();
    colorController.dispose();
    filmingExperienceController.dispose();
    additionalInfoController.dispose();
    priceController.dispose();
    super.onClose();
  }

  // General Information handlers
  void onCompanyNameChanged(String value) {
    animalRegistrationModel.value.companyName?.value = value;
  }

  void onPhoneChanged(String value) {
    animalRegistrationModel.value.phone?.value = value;
  }

  void onEmailChanged(String value) {
    animalRegistrationModel.value.email?.value = value;
  }

  void onLocationChanged(String value) {
    animalRegistrationModel.value.location?.value = value;
  }

  // Social Media handlers
  void onInstagramChanged(String value) {
    animalRegistrationModel.value.instagram?.value = value;
  }

  void onTiktokChanged(String value) {
    animalRegistrationModel.value.tiktok?.value = value;
  }

  // Animal Information handlers
  void onCategoryChanged(String? value) {
    if (value != null) {
      selectedCategory.value = value;
      animalRegistrationModel.value.selectedCategory?.value = value;
    }
  }

  void onAnimalTypeChanged(String value) {
    animalRegistrationModel.value.animalType?.value = value;
  }

  void onBreedChanged(String value) {
    animalRegistrationModel.value.breed?.value = value;
  }

  void onAgeGenderChanged(String value) {
    animalRegistrationModel.value.ageGender?.value = value;
  }

  void onSizeWeightChanged(String value) {
    animalRegistrationModel.value.sizeWeight?.value = value;
  }

  void onColorChanged(String value) {
    animalRegistrationModel.value.color?.value = value;
  }

  void onFilmingExperienceChanged(String value) {
    animalRegistrationModel.value.filmingExperience?.value = value;
  }

  void onAdditionalInfoChanged(String value) {
    animalRegistrationModel.value.additionalInfo?.value = value;
  }

  void onPriceChanged(String value) {
    animalRegistrationModel.value.price?.value = value;
  }

  void onPhotoSelected(List<PlatformFile> files) {
    selectedFiles.value = files;
    animalRegistrationModel.value.selectedFiles?.value = files;
  }

  void onSubmitPressed() {
    if (_validateForm()) {
      isLoading.value = true;
      _submitForm();
    }
  }

  bool _validateForm() {
    if (selectedSubcategoryId.value == null || selectedSubcategoryId.value!.isEmpty) {
      Get.snackbar('Ошибка', 'Выберите подкатегорию',
        backgroundColor: Colors.red, colorText: Colors.white);
      return false;
    }
    
    if (selectedServiceGroupId.value == null || selectedServiceGroupId.value!.isEmpty) {
      Get.snackbar('Ошибка', 'Выберите группу услуг',
        backgroundColor: Colors.red, colorText: Colors.white);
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

    if (selectedCategory.value.isEmpty) {
      Get.snackbar('Ошибка', 'Выберите категорию животного');
      return false;
    }

    if (animalTypeController.text.isEmpty) {
      Get.snackbar('Ошибка', 'Введите вид животного');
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
        "title": "${companyNameController.text.trim()} - ${animalTypeController.text.trim()}",
        "description": additionalInfoController.text.trim().isNotEmpty 
            ? additionalInfoController.text.trim() 
            : "Профессиональные животные для съемок",
        "price": int.tryParse(priceController.text.replaceAll(RegExp(r'[^\d]'), '')) ?? 25000,
        "address": locationController.text.trim(),
        // Temporarily disable cityId until backend supports regions as cities
        // "cityId": selectedCityId.value.isNotEmpty ? selectedCityId.value : null,
        
        // Category IDs (required) - now dynamically selected
        "categoryId": categoryId.isNotEmpty ? categoryId : "f7c8b2e4-3a6d-4e9f-b2c7-8d5e9a1b3c6f", // Animals category
        "subcategoryId": selectedSubcategoryId.value ?? "8a1b2c3d-4e5f-6a7b-8c9d-0e1f2a3b4c5d",
        "serviceGroupId": selectedServiceGroupId.value ?? "9b2c3d4e-5f6a-7b8c-9d0e-1f2a3b4c5d6e",
        
        // Company Information
        "companyName": companyNameController.text.trim(),
        "phoneNumber": phoneController.text.trim(),
        "email": emailController.text.trim(),
        "city": locationController.text.trim(),
        
        // Social Media
        "instagram": instagramController.text.trim(),
        "tiktok": tiktokController.text.trim(),
        
        // Animal Information
        "animalCategory": selectedCategory.value,
        "animalType": animalTypeController.text.trim(),
        "breed": breedController.text.trim(),
        "ageGender": ageGenderController.text.trim(),
        "sizeWeight": sizeWeightController.text.trim(),
        "color": colorController.text.trim(),
        "filmingExperience": filmingExperienceController.text.trim(),
        "additionalInfo": additionalInfoController.text.trim(),
        "price": priceController.text.trim(),
        
        // Additional fields for compatibility
        "firstName": companyNameController.text.trim().split(' ').first,
        "lastName": companyNameController.text.trim().split(' ').last,
        "gender": "other", // Not applicable for animals
        "birthDate": "01.01.2000", // Default value
        "aboutMe": "${animalTypeController.text.trim()} - ${additionalInfoController.text.trim()}",
      };

      print('📤 [Submit] Animal service data: $serviceData');

      // Convert selected files to File objects for API call
      List<File> imageFiles = [];
      for (var platformFile in selectedFiles) {
        if (platformFile.path != null) {
          imageFiles.add(File(platformFile.path!));
        }
      }

      print('📤 [Submit] Converting ${selectedFiles.length} animal photos to ${imageFiles.length} files');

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
          'Услуга с животными успешно создана!',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: appTheme.colorFFF78D,
          colorText: appTheme.whiteCustom,
          duration: Duration(seconds: 3),
        );
        
        // Navigate to home screen after success
        Get.offAllNamed(AppRoutes.homeScreen);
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
