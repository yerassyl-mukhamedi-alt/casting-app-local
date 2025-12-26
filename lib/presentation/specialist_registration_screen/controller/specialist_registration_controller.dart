import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'dart:math';
import '../models/specialist_registration_model.dart';
import '../../../core/app_export.dart';
import '../../../data/apiClient/api_client.dart';

class SpecialistRegistrationController extends GetxController {
  final ApiClient _apiClient = Get.find<ApiClient>();
  
  // Category data
  String categoryId = '';
  String categoryName = '';
  RxList<Map<String, dynamic>> subcategories = <Map<String, dynamic>>[].obs;
  RxList<Map<String, dynamic>> serviceGroups = <Map<String, dynamic>>[].obs;
  Rx<String?> selectedSubcategoryId = Rx<String?>(null);
  Rx<String?> selectedServiceGroupId = Rx<String?>(null);
  RxBool isLoadingCategoryData = false.obs;
  
  // Text controllers
  late TextEditingController firstNameController;
  late TextEditingController lastNameController;
  late TextEditingController patronymicController;
  late TextEditingController genderController;
  late TextEditingController birthDateController;
  late TextEditingController locationController;
  late TextEditingController phoneController;
  late TextEditingController emailController;
  late TextEditingController instagramController;
  late TextEditingController tiktokController;
  late TextEditingController otherLanguagesController;
  late TextEditingController workExperienceController;
  late TextEditingController skillsController;
  late TextEditingController aboutController;

  // Observable variables
  RxString selectedActivityType = ''.obs;
  RxList<String> selectedLanguages = <String>[].obs;
  RxList<PlatformFile> selectedPhotos = <PlatformFile>[].obs;
  RxList<PlatformFile> selectedPortfolio = <PlatformFile>[].obs;
  RxBool isLoading = false.obs;

  // City dropdown variables
  Rx<String> selectedCityId = ''.obs; // This will store the regionId
  Rx<String> selectedCityName = ''.obs;
  Rx<String> actualCityId = ''.obs; // This will store the actual cityId from API
  RxList<Map<String, dynamic>> cities = <Map<String, dynamic>>[].obs;
  RxBool isLoadingCities = false.obs;

  // Model
  Rx<SpecialistRegistrationModel> model = SpecialistRegistrationModel().obs;

  @override
  void onInit() {
    super.onInit();
    
    // Get category data from navigation arguments
    final arguments = Get.arguments;
    if (arguments != null) {
      categoryId = arguments['categoryId'] ?? '';
      categoryName = arguments['categoryName'] ?? '';
    }
    
    _initializeControllers();
    loadCities();
    if (categoryId.isNotEmpty) {
      fetchCategoryDetails();
    }
  }
  
  Future<void> fetchCategoryDetails() async {
    try {
      isLoadingCategoryData.value = true;
      
      print('🔄 [SpecialistRegistration] Fetching category details for: $categoryId');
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
          
          print('✅ [SpecialistRegistration] Loaded ${subcategories.length} subcategories');
        }
      }
    } catch (e) {
      print('❌ [SpecialistRegistration] Error fetching category details: $e');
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
        
        print('✅ [SpecialistRegistration] Loaded ${serviceGroups.length} service groups for subcategory');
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

  Future<void> loadCities() async {
    try {
      isLoadingCities.value = true;
      print('🔄 [SpecialistReg] Fetching Kazakhstan regions...');

      // Fetch regions with country=KZ filter
      final result = await _apiClient.getRegions(country: 'KZ');
      print('🔄 [SpecialistReg] API response: ${result['success']}');

      if (result['success'] == true && result['data'] != null) {
        // The API returns data directly, not nested
        final dynamic responseData = result['data'];
        List<dynamic> regionsData = [];

        // Check if it's nested or direct
        if (responseData is Map && responseData['data'] != null) {
          regionsData = responseData['data'] as List;
        } else if (responseData is List) {
          regionsData = responseData;
        }

        if (regionsData.isNotEmpty) {
          print('🔄 [SpecialistReg] Found ${regionsData.length} regions');

          // Convert regions to city list (treating regions as cities)
          List<Map<String, dynamic>> allCities = [];

          for (var region in regionsData) {
            String regionName = 'Unknown';

            if (region['translations'] != null && region['translations'] is List) {
              final translations = region['translations'] as List;

              // Try to find Russian translation first
              final ruTranslation = translations.firstWhere(
                (t) => t['language'] == 'ru',
                orElse: () => null,
              );

              if (ruTranslation != null) {
                regionName = ruTranslation['name'] ?? 'Unknown';
              } else {
                // Fallback to Uzbek
                final uzTranslation = translations.firstWhere(
                  (t) => t['language'] == 'uz',
                  orElse: () => null,
                );

                if (uzTranslation != null) {
                  regionName = uzTranslation['name'] ?? 'Unknown';
                } else if (translations.isNotEmpty) {
                  // Fallback to first available translation
                  regionName = translations[0]['name'] ?? 'Unknown';
                }
              }
            }
            
            allCities.add({
              'id': region['id']?.toString() ?? '',
              'name': regionName,
            });
          }
          
          // Sort cities - Almaty first, then Astana, then Shymkent
          allCities.sort((a, b) {
            final aName = a['name'].toString().toLowerCase();
            final bName = b['name'].toString().toLowerCase();

            if (aName.contains('almaty') || aName.contains('алматы')) return -1;
            if (bName.contains('almaty') || bName.contains('алматы')) return 1;
            if (aName.contains('astana') || aName.contains('астана')) return -1;
            if (bName.contains('astana') || bName.contains('астана')) return 1;
            if (aName.contains('shymkent') || aName.contains('шымкент')) return -1;
            if (bName.contains('shymkent') || bName.contains('шымкент')) return 1;
            return aName.compareTo(bName);
          });

          cities.value = allCities;
          print('✅ [SpecialistReg] Loaded ${cities.length} cities');

          // Set default city to Almaty if it's the first in the list
          if (cities.isNotEmpty && selectedCityId.value.isEmpty) {
            selectCity(cities.first['id'], cities.first['name']);
          }
        } else {
          print('⚠️ [SpecialistReg] No regions found');
          _loadFallbackCities();
        }
      } else {
        print('❌ [SpecialistReg] API request failed');
        _loadFallbackCities();
      }
    } catch (e) {
      print('❌ [SpecialistReg] Error loading cities: $e');
      _loadFallbackCities();
    } finally {
      isLoadingCities.value = false;
    }
  }
  
  void _loadFallbackCities() {
    print('🔄 [SpecialistReg] Loading fallback Kazakhstan cities');
    cities.value = [
      {'id': 'Almaty', 'name': 'Алматы'},
      {'id': 'Astana', 'name': 'Астана'},
      {'id': 'Shymkent', 'name': 'Шымкент'},
      {'id': 'Karaganda', 'name': 'Караганда'},
      {'id': 'Aktobe', 'name': 'Актобе'},
      {'id': 'Taraz', 'name': 'Тараз'},
      {'id': 'Pavlodar', 'name': 'Павлодар'},
      {'id': 'Ust-Kamenogorsk', 'name': 'Усть-Каменогорск'},
      {'id': 'Semey', 'name': 'Семей'},
      {'id': 'Atyrau', 'name': 'Атырау'},
      {'id': 'Kostanay', 'name': 'Костанай'},
      {'id': 'Kyzylorda', 'name': 'Кызылорда'},
      {'id': 'Oral', 'name': 'Уральск'},
      {'id': 'Petropavlovsk', 'name': 'Петропавловск'},
      {'id': 'Aktau', 'name': 'Актау'},
      {'id': 'Temirtau', 'name': 'Темиртау'},
      {'id': 'Turkestan', 'name': 'Туркестан'},
    ];

    // Set default to Almaty
    if (cities.isNotEmpty && selectedCityId.value.isEmpty) {
      selectCity(cities.first['id'], cities.first['name']);
    }
  }

  void selectCity(String regionId, String regionName) {
    // For Kazakhstan, store the regionId
    selectedCityId.value = regionId; // Store regionId
    selectedCityName.value = regionName;
    locationController.text = regionName;
    
    // Fetch the actual cityId for this region
    _fetchCityForRegion(regionId);
  }
  
  Future<void> _fetchCityForRegion(String regionId) async {
    try {
      print('🔄 [SpecialistReg] Fetching city for region: $regionId');
      
      // Fetch cities for this specific region
      final uri = Uri.parse('${ApiClient.baseUrl}/cities').replace(
        queryParameters: {'regionId': regionId}
      );
      
      final response = await http.get(uri, headers: _apiClient.headers);
      
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        
        if (data['data'] != null && data['data'] is List && (data['data'] as List).isNotEmpty) {
          final city = data['data'][0]; // Get the first (and only) city for UZ region
          final cityId = city['id']?.toString() ?? '';
          
          // Update the actual cityId
          actualCityId.value = cityId;
          print('✅ [SpecialistReg] Found cityId: $cityId for region: $regionId');
        } else {
          print('⚠️ [SpecialistReg] No city found for region: $regionId');
          actualCityId.value = '';
        }
      } else {
        print('❌ [SpecialistReg] Failed to fetch city for region');
        actualCityId.value = '';
      }
    } catch (e) {
      print('❌ [SpecialistReg] Error fetching city: $e');
      actualCityId.value = '';
    }
  }

  void _initializeControllers() {
    firstNameController = TextEditingController();
    lastNameController = TextEditingController();
    patronymicController = TextEditingController();
    genderController = TextEditingController();
    birthDateController = TextEditingController();
    locationController = TextEditingController();
    phoneController = TextEditingController();
    emailController = TextEditingController();
    instagramController = TextEditingController();
    tiktokController = TextEditingController();
    otherLanguagesController = TextEditingController();
    workExperienceController = TextEditingController();
    skillsController = TextEditingController();
    aboutController = TextEditingController();
  }

  void toggleLanguage(String language) {
    if (selectedLanguages.contains(language)) {
      selectedLanguages.remove(language);
    } else {
      selectedLanguages.add(language);
    }
  }

  void setActivityType(String? activityType) {
    selectedActivityType.value = activityType ?? '';
  }

  void handlePhotoSelection(List<PlatformFile> files) {
    selectedPhotos.value = files;
  }

  void handlePortfolioSelection(List<PlatformFile> files) {
    selectedPortfolio.value = files;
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
    if (firstNameController.text.isEmpty) {
      Get.snackbar('Ошибка', 'Поле "Имя" обязательно для заполнения');
      return false;
    }
    if (lastNameController.text.isEmpty) {
      Get.snackbar('Ошибка', 'Поле "Фамилия" обязательно для заполнения');
      return false;
    }
    if (genderController.text.isEmpty) {
      Get.snackbar('Ошибка', 'Поле "Пол" обязательно для заполнения');
      return false;
    }
    if (birthDateController.text.isEmpty) {
      Get.snackbar('Ошибка', 'Поле "Дата рождения" обязательно для заполнения');
      return false;
    }
    if (locationController.text.isEmpty) {
      Get.snackbar('Ошибка', 'Поле "Город/область" обязательно для заполнения');
      return false;
    }
    if (phoneController.text.isEmpty) {
      Get.snackbar(
          'Ошибка', 'Поле "Номер телефона" обязательно для заполнения');
      return false;
    }
    if (emailController.text.isEmpty) {
      Get.snackbar(
          'Ошибка', 'Поле "Электронная почта" обязательно для заполнения');
      return false;
    }
    if (selectedLanguages.isEmpty && otherLanguagesController.text.isEmpty) {
      Get.snackbar(
          'Ошибка', 'Выберите хотя бы один язык или укажите другие языки');
      return false;
    }
    if (selectedActivityType.value.isEmpty) {
      Get.snackbar('Ошибка', 'Выберите вид деятельности');
      return false;
    }
    if (aboutController.text.isEmpty) {
      Get.snackbar('Ошибка', 'Поле "О себе" обязательно для заполнения');
      return false;
    }
    return true;
  }

  void submitForm() async {
    if (!_validateForm()) return;

    isLoading.value = true;

    try {
      // Prepare service data according to API structure
      final serviceData = {
        "title": "${firstNameController.text} ${lastNameController.text} - ${selectedActivityType.value} Services",
        "description": aboutController.text.isNotEmpty 
            ? aboutController.text 
            : "Professional ${selectedActivityType.value} services available",
        "price": 20000, // Default price for specialist services
        "address": locationController.text.isNotEmpty 
            ? locationController.text 
            : "Location not specified",
        // For Uzbekistan: only send cityId (not regionId)
        "cityId": actualCityId.value.isNotEmpty ? actualCityId.value : null,
        
        // Category IDs - now dynamically selected
        "categoryId": categoryId.isNotEmpty ? categoryId : "a1e40093-b065-48e3-8a25-b673e3739e6d",
        "subcategoryId": selectedSubcategoryId.value ?? "14e0d7aa-ca39-481c-af81-eba8f4a62d06",
        "serviceGroupId": selectedServiceGroupId.value ?? "d840cb0c-b5d0-424a-8bb3-f296df472168",
        
        // Images - convert file paths to URLs (in real app, upload files first)
        "images": selectedPhotos.map((file) => "https://storage.url/${file.name}").toList(),
        
        // Personal Information
        "firstName": firstNameController.text,
        "lastName": lastNameController.text,
        "patronymic": patronymicController.text,
        "gender": genderController.text.toLowerCase() == 'мужской' ? 'male' : 'female',
        "birthDate": birthDateController.text,
        "citizenship": "Узбекистан",
        "nationality": "Узбек",
        "location": locationController.text,
        
        // Work Information
        "shift": "flexible",
        "shiftPrice": 20000,
        
        // Contact Information
        "email": emailController.text,
        "instagram": instagramController.text,
        "tiktok": tiktokController.text,
        
        // Languages
        "languages": selectedLanguages.toList(),
        "otherLanguages": otherLanguagesController.text,
        
        // Physical Characteristics (default values for specialist)
        "appearanceType": "mixed",
        "height": "170",
        "weight": "70",
        "clothingSize": "M",
        "shoeSize": "40",
        "eyeColor": "Карие",
        "hairColor": "Темные",
        
        // Skills
        "basicSkills": [selectedActivityType.value],
        "sportsType": "",
        "danceType": selectedActivityType.value == "dancer" ? "modern" : "",
        "instrumentType": selectedActivityType.value == "singer" ? "voice" : "",
        "otherSkills": skillsController.text,
        
        // Driving (default values)
        "vehicleTypes": [],
        "licenseCategories": [],
        "transmissionTypes": [],
        
        // About and Portfolio
        "aboutMe": aboutController.text,
        "photos": selectedPhotos.map((file) => "https://storage.url/${file.name}").toList(),
        "portfolio": selectedPortfolio.map((file) => "https://storage.url/${file.name}").toList(),
        
        // Additional specialist fields
        "activityType": selectedActivityType.value,
        "workExperience": workExperienceController.text,
        "skills": skillsController.text,
      };

      print('📤 [Submit] Specialist service data: $serviceData');

      // Call API
      final result = await _apiClient.createService(serviceData);

      if (result['success'] == true) {
        Get.snackbar(
          'Успешно',
          'Услуга успешно создана!',
          backgroundColor: appTheme.greenCustom,
          colorText: appTheme.whiteCustom,
          duration: Duration(seconds: 3),
        );

        // Navigate to home screen after success
        Get.offAllNamed(AppRoutes.homeScreen);
      } else {
        Get.snackbar(
          'Ошибка',
          result['error'] ?? 'Не удалось создать услугу',
          backgroundColor: appTheme.redCustom,
          colorText: appTheme.whiteCustom,
          duration: Duration(seconds: 5),
        );
      }
    } catch (e) {
      Get.snackbar(
        'Ошибка',
        'Произошла ошибка при отправке формы: ${e.toString()}',
        backgroundColor: appTheme.redCustom,
        colorText: appTheme.whiteCustom,
        duration: Duration(seconds: 5),
      );
    } finally {
      isLoading.value = false;
    }
  }


  @override
  void onClose() {
    firstNameController.dispose();
    lastNameController.dispose();
    patronymicController.dispose();
    genderController.dispose();
    birthDateController.dispose();
    locationController.dispose();
    phoneController.dispose();
    emailController.dispose();
    instagramController.dispose();
    tiktokController.dispose();
    otherLanguagesController.dispose();
    workExperienceController.dispose();
    skillsController.dispose();
    aboutController.dispose();
    super.onClose();
  }
}
