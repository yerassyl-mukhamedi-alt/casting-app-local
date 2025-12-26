import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'dart:math';
import 'dart:io';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/casting_service_registration_model.dart';
import '../models/language_skill_model.dart';
import '../models/basic_skill_model.dart';
import '../models/vehicle_type_model.dart';
import '../models/license_category_model.dart';
import '../models/transmission_type_model.dart';
import '../../../core/app_export.dart';
import '../../../data/apiClient/api_client.dart';
import '../../../widgets/dialogs/promotion_dialog.dart';

class CastingServiceRegistrationController extends GetxController {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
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
  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController patronymicController = TextEditingController();
  TextEditingController birthDateController = TextEditingController();
  TextEditingController citizenshipController = TextEditingController();
  TextEditingController nationalityController = TextEditingController();
  TextEditingController locationController = TextEditingController();
  TextEditingController shiftPriceController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController instagramController = TextEditingController();
  TextEditingController tiktokController = TextEditingController();
  TextEditingController otherLanguagesController = TextEditingController();
  TextEditingController heightController = TextEditingController();
  TextEditingController weightController = TextEditingController();
  TextEditingController clothingSizeController = TextEditingController();
  TextEditingController shoeSizeController = TextEditingController();
  TextEditingController eyeColorController = TextEditingController();
  TextEditingController hairColorController = TextEditingController();
  TextEditingController otherSkillsController = TextEditingController();
  TextEditingController aboutMeController = TextEditingController();

  // Observable variables
  Rx<String> selectedGender = ''.obs;
  Rx<String> selectedShift = ''.obs;
  Rx<String> selectedAppearanceType = ''.obs;
  Rx<String> selectedSportsType = ''.obs;
  Rx<String> selectedDanceType = ''.obs;
  Rx<String> selectedInstrumentType = ''.obs;
  Rx<String> selectedCityId = ''.obs; // This will store the regionId
  Rx<String> selectedCityName = ''.obs;
  Rx<String> actualCityId = ''.obs; // This will store the actual cityId from API
  RxList<Map<String, dynamic>> cities = <Map<String, dynamic>>[].obs;
  RxBool isLoadingCities = false.obs;

  // File variables
  Rx<List<PlatformFile>> selectedPhotos = Rx<List<PlatformFile>>(
      <PlatformFile>[]); // Modified: Fixed type assignment
  Rx<List<PlatformFile>> selectedPortfolio = Rx<List<PlatformFile>>(
      <PlatformFile>[]); // Modified: Fixed type assignment

  // List variables
  RxList<LanguageSkillModel> languageSkills = <LanguageSkillModel>[].obs;
  RxList<BasicSkillModel> basicSkills = <BasicSkillModel>[].obs;
  RxList<VehicleTypeModel> vehicleTypes = <VehicleTypeModel>[].obs;
  RxList<LicenseCategoryModel> licenseCategories = <LicenseCategoryModel>[].obs;
  RxList<TransmissionTypeModel> transmissionTypes =
      <TransmissionTypeModel>[].obs;

  // Model
  Rx<CastingServiceRegistrationModel> castingServiceRegistrationModel =
      CastingServiceRegistrationModel().obs;

  @override
  void onInit() {
    super.onInit();

    // Get category data from navigation arguments
    final arguments = Get.arguments;
    if (arguments != null) {
      categoryId = arguments['categoryId'] ?? '';
      categoryName = arguments['categoryName'] ?? '';
    }

    initializeData();
    loadCities();
    if (categoryId.isNotEmpty) {
      fetchCategoryDetails();
    }
  }

  void autofillForm() {
    // Personal Information
    firstNameController.text = 'John';
    lastNameController.text = 'Doe';
    patronymicController.text = 'Michael';
    birthDateController.text = '01.01.1990';
    citizenshipController.text = 'Uzbekistan';
    nationalityController.text = 'Uzbek';

    // Work Information
    selectedGender.value = 'Мужской';
    selectedShift.value = 'Полный день';
    shiftPriceController.text = '50000';

    // Contact Information - Email in English format
    phoneController.text = '+998901234567';
    emailController.text = 'john.doe@example.com';
    instagramController.text = '@johndoe';
    tiktokController.text = '@johndoe_casting';

    // Physical Characteristics
    selectedAppearanceType.value = 'Европейский';
    heightController.text = '180';
    weightController.text = '75';
    clothingSizeController.text = 'L';
    shoeSizeController.text = '42';
    eyeColorController.text = 'Карие';
    hairColorController.text = 'Черные';

    // Skills
    selectedSportsType.value = 'Футбол';
    selectedDanceType.value = 'Современные';
    selectedInstrumentType.value = 'Гитара';
    otherSkillsController.text = 'Актерское мастерство, вокал';

    // Languages - Select some languages
    if (languageSkills.length >= 2) {
      languageSkills[0].isSelected?.value = true; // узбекский
      languageSkills[1].isSelected?.value = true; // русский
    }

    // Basic Skills - Select some skills
    if (basicSkills.length >= 3) {
      basicSkills[0].isSelected?.value = true; // боевые искусства
      basicSkills[5].isSelected?.value = true; // спорт
      basicSkills[7].isSelected?.value = true; // танцы
    }

    // Vehicle Types - Select car
    if (vehicleTypes.length >= 1) {
      vehicleTypes[0].isSelected?.value = true; // автомобиль
    }

    // License Categories - Select B
    if (licenseCategories.length >= 10) {
      licenseCategories[9].isSelected?.value = true; // В
    }

    // Transmission Types - Select automatic and manual
    if (transmissionTypes.length >= 1) {
      transmissionTypes[0].isSelected?.value = true; // автомат и механика
    }

    // About Me
    aboutMeController.text = 'Experienced casting professional with 5+ years in the industry. Fluent in multiple languages and skilled in various performance arts. Available for film, TV, and commercial projects.';

    // Refresh all observable lists
    languageSkills.refresh();
    basicSkills.refresh();
    vehicleTypes.refresh();
    licenseCategories.refresh();
    transmissionTypes.refresh();

    Get.snackbar(
      'Автозаполнение',
      'Форма заполнена тестовыми данными',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: appTheme.colorFFF78D,
      colorText: appTheme.blackCustom,
      duration: Duration(seconds: 2),
    );
  }
  
  Future<void> fetchCategoryDetails() async {
    try {
      isLoadingCategoryData.value = true;
      
      print('🔄 [CastingRegistration] Fetching category details for: $categoryId');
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
          
          print('✅ [CastingRegistration] Loaded ${subcategories.length} subcategories');
        }
      }
    } catch (e) {
      print('❌ [CastingRegistration] Error fetching category details: $e');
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
        
        print('✅ [CastingRegistration] Loaded ${serviceGroups.length} service groups for subcategory');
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

  void initializeData() {
    // Initialize language skills
    languageSkills.value = [
      LanguageSkillModel(name: 'узбекский'.obs, isSelected: false.obs),
      LanguageSkillModel(name: 'русский'.obs, isSelected: false.obs),
      LanguageSkillModel(name: 'английский'.obs, isSelected: false.obs),
    ];

    // Initialize basic skills
    basicSkills.value = [
      BasicSkillModel(name: 'боевые искусства'.obs, isSelected: false.obs),
      BasicSkillModel(name: 'музыка'.obs, isSelected: false.obs),
      BasicSkillModel(name: 'велосипед'.obs, isSelected: false.obs),
      BasicSkillModel(name: 'плавание'.obs, isSelected: false.obs),
      BasicSkillModel(name: 'верховая езда'.obs, isSelected: false.obs),
      BasicSkillModel(name: 'спорт'.obs, isSelected: false.obs),
      BasicSkillModel(name: 'вокал'.obs, isSelected: false.obs),
      BasicSkillModel(name: 'танцы'.obs, isSelected: false.obs),
      BasicSkillModel(name: 'гимнастика'.obs, isSelected: false.obs),
    ];

    // Initialize vehicle types
    vehicleTypes.value = [
      VehicleTypeModel(name: 'автомобиль'.obs, isSelected: false.obs),
      VehicleTypeModel(name: 'автобус'.obs, isSelected: false.obs),
      VehicleTypeModel(name: 'мотоцикл'.obs, isSelected: false.obs),
      VehicleTypeModel(name: 'мопед'.obs, isSelected: false.obs),
      VehicleTypeModel(name: 'грузовик'.obs, isSelected: false.obs),
      VehicleTypeModel(name: 'самокат'.obs, isSelected: false.obs),
    ];

    // Initialize license categories
    licenseCategories.value = [
      LicenseCategoryModel(name: 'А1'.obs, isSelected: false.obs),
      LicenseCategoryModel(name: 'С1'.obs, isSelected: false.obs),
      LicenseCategoryModel(name: 'D1E'.obs, isSelected: false.obs),
      LicenseCategoryModel(name: 'А'.obs, isSelected: false.obs),
      LicenseCategoryModel(name: 'С1Е'.obs, isSelected: false.obs),
      LicenseCategoryModel(name: 'D'.obs, isSelected: false.obs),
      LicenseCategoryModel(name: 'В1'.obs, isSelected: false.obs),
      LicenseCategoryModel(name: 'С'.obs, isSelected: false.obs),
      LicenseCategoryModel(name: 'DE'.obs, isSelected: false.obs),
      LicenseCategoryModel(name: 'В'.obs, isSelected: false.obs),
      LicenseCategoryModel(name: 'СЕ'.obs, isSelected: false.obs),
      LicenseCategoryModel(name: 'Tm'.obs, isSelected: false.obs),
      LicenseCategoryModel(name: 'ВЕ'.obs, isSelected: false.obs),
      LicenseCategoryModel(name: 'D1'.obs, isSelected: false.obs),
      LicenseCategoryModel(name: 'Tb'.obs, isSelected: false.obs),
    ];

    // Initialize transmission types
    transmissionTypes.value = [
      TransmissionTypeModel(
          name: 'автомат и механика'.obs, isSelected: false.obs),
      TransmissionTypeModel(name: 'только автомат'.obs, isSelected: false.obs),
    ];
  }

  void setGender(String? gender) {
    selectedGender.value = gender ?? '';
  }

  void setShift(String? shift) {
    selectedShift.value = shift ?? '';
  }

  void setAppearanceType(String? type) {
    selectedAppearanceType.value = type ?? '';
  }

  void setSportsType(String? type) {
    selectedSportsType.value = type ?? '';
  }

  void setDanceType(String? type) {
    selectedDanceType.value = type ?? '';
  }

  void setInstrumentType(String? type) {
    selectedInstrumentType.value = type ?? '';
  }

  void setPhotos(List<PlatformFile> files) {
    selectedPhotos.value = files;
  }

  void setPortfolio(List<PlatformFile> files) {
    selectedPortfolio.value = files;
  }

  Future<void> loadCities() async {
    try {
      isLoadingCities.value = true;
      print('🔄 [ServiceReg] Fetching Kazakhstan regions...');

      // Fetch regions with country=KZ filter
      final result = await _apiClient.getRegions(country: 'KZ');
      print('🔄 [ServiceReg] API response: ${result['success']}');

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
          print('🔄 [ServiceReg] Found ${regionsData.length} regions');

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
          print('✅ [ServiceReg] Loaded ${cities.length} cities');

          // Set default city to Almaty if it's the first in the list
          if (cities.isNotEmpty && selectedCityId.value.isEmpty) {
            // Use await since selectCity is now async
            selectCity(cities.first['id'], cities.first['name']).then((_) {
              print('✅ [ServiceReg] Default city set with cityId: ${actualCityId.value}');
            });
          }
        } else {
          print('⚠️ [ServiceReg] No regions found');
          _loadFallbackCities();
        }
      } else {
        print('❌ [ServiceReg] API request failed');
        _loadFallbackCities();
      }
    } catch (e) {
      print('❌ [ServiceReg] Error loading cities: $e');
      _loadFallbackCities();
    } finally {
      isLoadingCities.value = false;
    }
  }
  
  void _loadFallbackCities() {
    print('🔄 [ServiceReg] Loading fallback Kazakhstan cities');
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

  Future<void> selectCity(String regionId, String regionName) async {
    // For Kazakhstan, store the regionId
    selectedCityId.value = regionId; // Store regionId temporarily
    selectedCityName.value = regionName;
    locationController.text = regionName;
    
    // Fetch the actual cityId for this region and wait for it
    await _fetchCityForRegion(regionId);
  }
  
  Future<void> _fetchCityForRegion(String regionId) async {
    try {
      print('🔄 [ServiceReg] Fetching city for region: $regionId');
      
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
          print('✅ [ServiceReg] Found cityId: $cityId for region: $regionId');
        } else {
          print('⚠️ [ServiceReg] No city found for region: $regionId');
          actualCityId.value = '';
        }
      } else {
        print('❌ [ServiceReg] Failed to fetch city for region');
        actualCityId.value = '';
      }
    } catch (e) {
      print('❌ [ServiceReg] Error fetching city: $e');
      actualCityId.value = '';
    }
  }

  void toggleLanguageSelection(int index) {
    if (index < languageSkills.length) {
      languageSkills[index].isSelected?.value =
          !(languageSkills[index].isSelected?.value ?? false);
      languageSkills.refresh();
    }
  }

  void toggleBasicSkillSelection(int index) {
    if (index < basicSkills.length) {
      basicSkills[index].isSelected?.value =
          !(basicSkills[index].isSelected?.value ?? false);
      basicSkills.refresh();
    }
  }

  void toggleVehicleTypeSelection(int index) {
    if (index < vehicleTypes.length) {
      vehicleTypes[index].isSelected?.value =
          !(vehicleTypes[index].isSelected?.value ?? false);
      vehicleTypes.refresh();
    }
  }

  void toggleLicenseCategorySelection(int index) {
    if (index < licenseCategories.length) {
      licenseCategories[index].isSelected?.value =
          !(licenseCategories[index].isSelected?.value ?? false);
      licenseCategories.refresh();
    }
  }

  void toggleTransmissionSelection(int index) {
    if (index < transmissionTypes.length) {
      transmissionTypes[index].isSelected?.value =
          !(transmissionTypes[index].isSelected?.value ?? false);
      transmissionTypes.refresh();
    }
  }

  bool _validateRequiredFields() {
    // Check required fields according to API spec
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
    if (firstNameController.text.trim().isEmpty) {
      Get.snackbar('Ошибка', 'Имя обязательно для заполнения', 
        backgroundColor: Colors.red, colorText: Colors.white);
      return false;
    }
    if (lastNameController.text.trim().isEmpty) {
      Get.snackbar('Ошибка', 'Фамилия обязательна для заполнения', 
        backgroundColor: Colors.red, colorText: Colors.white);
      return false;
    }
    if (aboutMeController.text.trim().isEmpty) {
      Get.snackbar('Ошибка', 'Поле "О себе" обязательно для заполнения', 
        backgroundColor: Colors.red, colorText: Colors.white);
      return false;
    }
    if (shiftPriceController.text.trim().isEmpty) {
      Get.snackbar('Ошибка', 'Цена услуги обязательна для заполнения', 
        backgroundColor: Colors.red, colorText: Colors.white);
      return false;
    }
    if (selectedGender.value.isEmpty) {
      Get.snackbar('Ошибка', 'Выберите пол', 
        backgroundColor: Colors.red, colorText: Colors.white);
      return false;
    }
    if (birthDateController.text.trim().isEmpty) {
      Get.snackbar('Ошибка', 'Дата рождения обязательна для заполнения', 
        backgroundColor: Colors.red, colorText: Colors.white);
      return false;
    }
    if (emailController.text.trim().isEmpty) {
      Get.snackbar('Ошибка', 'Email обязателен для заполнения', 
        backgroundColor: Colors.red, colorText: Colors.white);
      return false;
    }
    
    // Validate email format
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(emailController.text.trim())) {
      Get.snackbar('Ошибка', 'Введите корректный email', 
        backgroundColor: Colors.red, colorText: Colors.white);
      return false;
    }
    
    // Validate that at least one image is selected
    if (selectedPhotos.value.isEmpty) {
      Get.snackbar('Ошибка', 'Добавьте хотя бы одно фото', 
        backgroundColor: Colors.red, colorText: Colors.white);
      return false;
    }
    
    return true;
  }

  void submitForm() async {
    if (!formKey.currentState!.validate() || !_validateRequiredFields()) {
      return;
    }

    try {
      // Show loading
      Get.dialog(
        Center(child: CircularProgressIndicator()),
        barrierDismissible: false,
      );

      // Prepare service data according to API structure
      // Debug: Log the IDs being sent
      print('🔍 [ServiceReg] Selected regionId: ${selectedCityId.value}');
      print('🔍 [ServiceReg] Actual cityId to send: ${actualCityId.value}');
      
      // If no cityId, wait a bit and try to fetch it again
      if (actualCityId.value.isEmpty && selectedCityId.value.isNotEmpty) {
        print('⚠️ [ServiceReg] CityId is empty, trying to fetch it now...');
        await _fetchCityForRegion(selectedCityId.value);
        print('🔍 [ServiceReg] After fetch, cityId: ${actualCityId.value}');
      }
      
      final serviceData = {
        // Basic Service Info (required)
        "title": "${firstNameController.text.trim()} ${lastNameController.text.trim()} - Casting Services",
        "description": aboutMeController.text.trim(),
        "price": int.tryParse(shiftPriceController.text.replaceAll(RegExp(r'[^\d]'), '')) ?? 0,
        "address": locationController.text.trim(),
        // For Uzbekistan: only send cityId (not regionId)
        "cityId": actualCityId.value.isNotEmpty ? actualCityId.value : null,
        
        // Category IDs (required) - now dynamically selected
        "categoryId": categoryId.isNotEmpty ? categoryId : "3d0cd6c5-bd47-47b9-a77a-43f124afed5a",
        "subcategoryId": selectedSubcategoryId.value ?? "14e0d7aa-ca39-481c-af81-eba8f4a62d06",
        "serviceGroupId": selectedServiceGroupId.value ?? "d840cb0c-b5d0-424a-8bb3-f296df472168",
        
        // Note: Images will be handled by multipart upload, not included in JSON data
        
        // Personal Information
        "firstName": firstNameController.text,
        "lastName": lastNameController.text,
        "patronymic": patronymicController.text,
        "gender": selectedGender.value,
        "birthDate": birthDateController.text,
        "citizenship": citizenshipController.text,
        "nationality": nationalityController.text,
        "location": selectedCityName.value.isNotEmpty ? selectedCityName.value : locationController.text,
        
        // Work Information
        "shift": selectedShift.value,
        "shiftPrice": int.tryParse(shiftPriceController.text.replaceAll(RegExp(r'[^\d]'), '')) ?? 15000,
        
        // Contact Information
        "email": emailController.text,
        "instagram": instagramController.text,
        "tiktok": tiktokController.text,
        
        // Languages
        "languages": _getSelectedLanguages(),
        "otherLanguages": otherLanguagesController.text,
        
        // Physical Characteristics
        "appearanceType": selectedAppearanceType.value,
        "height": heightController.text,
        "weight": weightController.text,
        "clothingSize": clothingSizeController.text,
        "shoeSize": shoeSizeController.text,
        "eyeColor": eyeColorController.text,
        "hairColor": hairColorController.text,
        
        // Skills
        "basicSkills": _getSelectedBasicSkills(),
        "sportsType": selectedSportsType.value,
        "danceType": selectedDanceType.value,
        "instrumentType": selectedInstrumentType.value,
        "otherSkills": otherSkillsController.text,
        
        // Driving
        "vehicleTypes": _getSelectedVehicleTypes(),
        "licenseCategories": _getSelectedLicenseCategories(),
        "transmissionTypes": _getSelectedTransmissionTypes(),
        
        // About and Portfolio
        "aboutMe": aboutMeController.text.trim(),
        // Note: Photos and portfolio files handled separately through multipart upload
      };

      print('📤 [Submit] Service data: $serviceData');

      // Convert PlatformFiles to File objects for API call
      List<File> imageFiles = [];
      for (var platformFile in selectedPhotos.value) {
        if (platformFile.path != null) {
          imageFiles.add(File(platformFile.path!));
        }
      }

      print('📤 [Submit] Converting ${selectedPhotos.value.length} photos to ${imageFiles.length} files');

      // Call API with images
      final result = await _apiClient.createServiceWithImages(
        serviceData: serviceData,
        images: imageFiles,
      );

      // Close loading dialog
      Get.back();

      if (result['success'] == true) {
        // Get the created service ID
        final serviceId = result['data']?['id']?.toString() ?? '';
        
        Get.snackbar(
          'Успех',
          'Услуга успешно создана!',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: appTheme.colorFFF78D,
          colorText: appTheme.whiteCustom,
          duration: Duration(seconds: 2),
        );
        
        // Show promotion dialog after a short delay
        Future.delayed(Duration(seconds: 1), () {
          if (serviceId.isNotEmpty) {
            Get.dialog(
              PromotionDialog(
                serviceId: serviceId,
                onComplete: (promoted) {
                  // Navigate to home screen after dialog closes
                  Future.delayed(Duration(milliseconds: 500), () {
                    Get.offAllNamed(AppRoutes.homeScreen);
                  });
                },
              ),
              barrierDismissible: false,
            );
          } else {
            // If no service ID, navigate to home screen
            Get.offAllNamed(AppRoutes.homeScreen);
          }
        });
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

  // Helper methods to get selected items
  List<String> _getSelectedLanguages() {
    List<String> selected = [];
    for (var language in languageSkills) {
      if (language.isSelected?.value == true) {
        selected.add(language.name?.value ?? '');
      }
    }
    return selected;
  }

  List<String> _getSelectedBasicSkills() {
    List<String> selected = [];
    for (var skill in basicSkills) {
      if (skill.isSelected?.value == true) {
        selected.add(skill.name?.value ?? '');
      }
    }
    return selected;
  }

  List<String> _getSelectedVehicleTypes() {
    List<String> selected = [];
    for (var vehicle in vehicleTypes) {
      if (vehicle.isSelected?.value == true) {
        selected.add(vehicle.name?.value ?? '');
      }
    }
    return selected;
  }

  List<String> _getSelectedLicenseCategories() {
    List<String> selected = [];
    for (var license in licenseCategories) {
      if (license.isSelected?.value == true) {
        selected.add(license.name?.value ?? '');
      }
    }
    return selected;
  }

  List<String> _getSelectedTransmissionTypes() {
    List<String> selected = [];
    for (var transmission in transmissionTypes) {
      if (transmission.isSelected?.value == true) {
        selected.add(transmission.name?.value ?? '');
      }
    }
    return selected;
  }


  // Image Selection Methods
  Future<void> selectImages() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.image,
        allowMultiple: true,
        allowedExtensions: ['jpg', 'jpeg', 'png'],
      );

      if (result != null && result.files.isNotEmpty) {
        // Limit to maximum 10 images as per API spec
        final selectedFiles = result.files.take(10).toList();
        selectedPhotos.value = selectedFiles;
        
        Get.snackbar(
          'Успех',
          'Выбрано ${selectedFiles.length} изображений',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: appTheme.colorFFF78D,
          colorText: appTheme.blackCustom,
          duration: Duration(seconds: 2),
        );
      }
    } catch (e) {
      print('❌ [FilePicker] Error selecting images: $e');
      Get.snackbar(
        'Ошибка',
        'Не удалось выбрать изображения',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: appTheme.whiteCustom,
        duration: Duration(seconds: 3),
      );
    }
  }

  Future<void> selectPortfolioFiles() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.image,
        allowMultiple: true,
        allowedExtensions: ['jpg', 'jpeg', 'png', 'pdf'],
      );

      if (result != null && result.files.isNotEmpty) {
        selectedPortfolio.value = result.files;
        
        Get.snackbar(
          'Успех',
          'Выбрано ${result.files.length} файлов портфолио',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: appTheme.colorFFF78D,
          colorText: appTheme.blackCustom,
          duration: Duration(seconds: 2),
        );
      }
    } catch (e) {
      print('❌ [FilePicker] Error selecting portfolio files: $e');
      Get.snackbar(
        'Ошибка',
        'Не удалось выбрать файлы портфолио',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: appTheme.whiteCustom,
        duration: Duration(seconds: 3),
      );
    }
  }

  void removeImage(int index) {
    if (index >= 0 && index < selectedPhotos.value.length) {
      final updatedList = List<PlatformFile>.from(selectedPhotos.value);
      updatedList.removeAt(index);
      selectedPhotos.value = updatedList;
    }
  }

  void removePortfolioFile(int index) {
    if (index >= 0 && index < selectedPortfolio.value.length) {
      final updatedList = List<PlatformFile>.from(selectedPortfolio.value);
      updatedList.removeAt(index);
      selectedPortfolio.value = updatedList;
    }
  }

  @override
  void onClose() {
    firstNameController.dispose();
    lastNameController.dispose();
    patronymicController.dispose();
    birthDateController.dispose();
    citizenshipController.dispose();
    nationalityController.dispose();
    locationController.dispose();
    shiftPriceController.dispose();
    phoneController.dispose();
    emailController.dispose();
    instagramController.dispose();
    tiktokController.dispose();
    otherLanguagesController.dispose();
    heightController.dispose();
    weightController.dispose();
    clothingSizeController.dispose();
    shoeSizeController.dispose();
    eyeColorController.dispose();
    hairColorController.dispose();
    otherSkillsController.dispose();
    aboutMeController.dispose();
    super.onClose();
  }
}
