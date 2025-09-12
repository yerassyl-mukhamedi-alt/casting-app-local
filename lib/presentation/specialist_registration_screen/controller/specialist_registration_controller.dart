import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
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

        // Navigate to main page after success
        Get.offAllNamed(AppRoutes.mainPageScreen);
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

  void autofillDebugData() {
    final random = Random();
    
    // Random names and data
    final firstNames = ['Александр', 'Дмитрий', 'Максим', 'Артем', 'Иван', 'Анна', 'Мария', 'Елена', 'Ольга', 'Татьяна'];
    final lastNames = ['Иванов', 'Петров', 'Сидоров', 'Козлов', 'Васильев', 'Иванова', 'Петрова', 'Сидорова', 'Козлова', 'Васильева'];
    final patronymics = ['Александрович', 'Дмитриевич', 'Максимович', 'Артемович', 'Иванович', 'Александровна', 'Дмитриевна', 'Максимовна', 'Артемовна', 'Ивановна'];
    final cities = ['Ташкент', 'Самарканд', 'Бухара', 'Андижан', 'Наманган', 'Фергана', 'Нукус', 'Карши', 'Термез', 'Коканд'];
    final genders = ['Мужской', 'Женский'];
    final activityTypes = ['actor', 'model', 'dancer', 'singer', 'presenter'];
    final languages = ['узбекский', 'русский', 'английский'];
    
    // Fill text controllers
    firstNameController.text = firstNames[random.nextInt(firstNames.length)];
    lastNameController.text = lastNames[random.nextInt(lastNames.length)];
    patronymicController.text = patronymics[random.nextInt(patronymics.length)];
    genderController.text = genders[random.nextInt(genders.length)];
    birthDateController.text = '${random.nextInt(28) + 1}.${random.nextInt(12) + 1}.${1980 + random.nextInt(25)}';
    locationController.text = cities[random.nextInt(cities.length)];
    phoneController.text = '+998${90 + random.nextInt(9)}${random.nextInt(9000000) + 1000000}';
    emailController.text = '${firstNameController.text.toLowerCase()}.${lastNameController.text.toLowerCase()}@example.com';
    instagramController.text = '@${firstNameController.text.toLowerCase()}_${lastNameController.text.toLowerCase()}';
    tiktokController.text = '@${firstNameController.text.toLowerCase()}_tiktok';
    otherLanguagesController.text = 'Французский, Немецкий, Турецкий';
    workExperienceController.text = '${random.nextInt(15) + 1} лет опыта работы в области ${activityTypes[random.nextInt(activityTypes.length)]}';
    skillsController.text = 'Актерское мастерство, Импровизация, Работа с камерой, Сценическая речь';
    aboutController.text = 'Профессиональный специалист с большим опытом работы. Ответственный подход к делу, креативность и готовность к новым вызовам. Работал над различными проектами и имею обширное портфолио.';
    
    // Set random selections using setter method
    setActivityType(activityTypes[random.nextInt(activityTypes.length)]);
    
    // Randomly select languages
    selectedLanguages.clear();
    for (String language in languages) {
      if (random.nextBool()) {
        selectedLanguages.add(language);
      }
    }
    // Ensure at least one language is selected
    if (selectedLanguages.isEmpty) {
      selectedLanguages.add(languages[random.nextInt(languages.length)]);
    }
    
    Get.snackbar(
      'Debug',
      'Форма заполнена тестовыми данными',
      snackPosition: SnackPosition.TOP,
      backgroundColor: Colors.orange[600],
      colorText: Colors.white,
      duration: Duration(seconds: 2),
    );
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
