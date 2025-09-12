import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'dart:math';
import 'dart:io';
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
    if (categoryId.isNotEmpty) {
      fetchCategoryDetails();
    }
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
      final serviceData = {
        // Basic Service Info (required)
        "title": "${firstNameController.text.trim()} ${lastNameController.text.trim()} - Casting Services",
        "description": aboutMeController.text.trim(),
        "price": int.tryParse(shiftPriceController.text.replaceAll(RegExp(r'[^\d]'), '')) ?? 0,
        "address": locationController.text.trim(),
        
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
        "location": locationController.text,
        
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
                  // Navigate to main page after dialog closes
                  Future.delayed(Duration(milliseconds: 500), () {
                    Get.offAllNamed(AppRoutes.mainPageScreen);
                  });
                },
              ),
              barrierDismissible: false,
            );
          } else {
            // If no service ID, navigate to main page
            Get.offAllNamed(AppRoutes.mainPageScreen);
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

  void autofillDebugData() {
    final random = Random();
    
    // Random names and data
    final firstNames = ['Александр', 'Дмитрий', 'Максим', 'Артем', 'Иван', 'Анна', 'Мария', 'Елена', 'Ольга', 'Татьяна'];
    final lastNames = ['Иванов', 'Петров', 'Сидоров', 'Козлов', 'Васильев', 'Иванова', 'Петрова', 'Сидорова', 'Козлова', 'Васильева'];
    final patronymics = ['Александрович', 'Дмитриевич', 'Максимович', 'Артемович', 'Иванович', 'Александровна', 'Дмитриевна', 'Максимовна', 'Артемовна', 'Ивановна'];
    final cities = ['Ташкент', 'Самарканд', 'Бухара', 'Андижан', 'Наманган', 'Фергана', 'Нукус', 'Карши', 'Термез', 'Коканд'];
    final nationalities = ['узбек', 'русский', 'таджик', 'казах', 'киргиз', 'туркмен', 'татар', 'украинец'];
    final eyeColors = ['карие', 'голубые', 'зеленые', 'серые', 'черные'];
    final hairColors = ['черные', 'каштановые', 'светлые', 'рыжие', 'темно-русые', 'седые'];
    final genders = ['male', 'female'];
    final shifts = ['day', 'night', 'flexible'];
    final appearanceTypes = ['european', 'asian', 'mixed'];
    final sportsTypes = ['football', 'basketball', 'tennis', 'swimming', 'boxing'];
    final danceTypes = ['ballroom', 'hip-hop', 'ballet', 'folk', 'modern'];
    final instrumentTypes = ['piano', 'guitar', 'violin', 'drums', 'flute'];
    
    // Fill text controllers
    firstNameController.text = firstNames[random.nextInt(firstNames.length)];
    lastNameController.text = lastNames[random.nextInt(lastNames.length)];
    patronymicController.text = patronymics[random.nextInt(patronymics.length)];
    birthDateController.text = '${random.nextInt(28) + 1}.${random.nextInt(12) + 1}.${1980 + random.nextInt(25)}';
    citizenshipController.text = 'Узбекистан';
    nationalityController.text = nationalities[random.nextInt(nationalities.length)];
    locationController.text = cities[random.nextInt(cities.length)];
    shiftPriceController.text = '${(random.nextInt(500) + 100) * 1000}';
    phoneController.text = '+998${90 + random.nextInt(9)}${random.nextInt(9000000) + 1000000}';
    emailController.text = '${firstNameController.text.toLowerCase()}.${lastNameController.text.toLowerCase()}@example.com';
    instagramController.text = '@${firstNameController.text.toLowerCase()}_${lastNameController.text.toLowerCase()}';
    tiktokController.text = '@${firstNameController.text.toLowerCase()}_tiktok';
    otherLanguagesController.text = 'Французский, Немецкий';
    heightController.text = '${160 + random.nextInt(30)}';
    weightController.text = '${50 + random.nextInt(40)}';
    clothingSizeController.text = '${38 + random.nextInt(10) * 2}';
    shoeSizeController.text = '${36 + random.nextInt(12)}';
    eyeColorController.text = eyeColors[random.nextInt(eyeColors.length)];
    hairColorController.text = hairColors[random.nextInt(hairColors.length)];
    otherSkillsController.text = 'Фотография, Видеомонтаж, Дизайн';
    aboutMeController.text = 'Опытный актер с большим опытом работы в театре и кино. Готов к новым вызовам и интересным проектам. Обладаю хорошими коммуникативными навыками и профессиональным подходом к работе.';
    
    // Set random selections and trigger setters for dropdowns
    setGender(genders[random.nextInt(genders.length)]);
    setShift(shifts[random.nextInt(shifts.length)]);
    setAppearanceType(appearanceTypes[random.nextInt(appearanceTypes.length)]);
    setSportsType(sportsTypes[random.nextInt(sportsTypes.length)]);
    setDanceType(danceTypes[random.nextInt(danceTypes.length)]);
    setInstrumentType(instrumentTypes[random.nextInt(instrumentTypes.length)]);
    
    // Randomly toggle language skills
    for (int i = 0; i < languageSkills.length; i++) {
      if (random.nextBool()) {
        toggleLanguageSelection(i);
      }
    }
    
    // Randomly toggle basic skills
    for (int i = 0; i < basicSkills.length; i++) {
      if (random.nextBool()) {
        toggleBasicSkillSelection(i);
      }
    }
    
    // Randomly toggle vehicle types
    for (int i = 0; i < vehicleTypes.length; i++) {
      if (random.nextBool()) {
        toggleVehicleTypeSelection(i);
      }
    }
    
    // Randomly toggle license categories
    for (int i = 0; i < licenseCategories.length; i++) {
      if (random.nextBool() && random.nextBool()) { // Less likely to select
        toggleLicenseCategorySelection(i);
      }
    }
    
    // Randomly toggle transmission types
    if (random.nextBool()) {
      toggleTransmissionSelection(0);
    } else {
      toggleTransmissionSelection(1);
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
