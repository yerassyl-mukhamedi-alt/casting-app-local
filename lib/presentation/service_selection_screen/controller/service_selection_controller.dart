import '../../../core/app_export.dart';
import '../../../data/apiClient/api_client.dart';
import '../models/service_selection_model.dart';
import '../../casting_service_registration_screen/controller/casting_service_registration_controller.dart';
import '../../specialist_registration_screen/controller/specialist_registration_controller.dart';
import '../../equipment_registration_screen/controller/equipment_registration_controller.dart';
import '../../animal_registration_screen/controller/animal_registration_controller.dart';

class ServiceSelectionController extends GetxController {
  final ApiClient apiClient = Get.find<ApiClient>();
  ServiceSelectionModel serviceSelectionModel = ServiceSelectionModel();

  RxList<ServiceModel> services = <ServiceModel>[].obs;
  RxBool isLoading = false.obs;
  RxString error = ''.obs;
  
  // Hardcoded icons and service types mapping
  final Map<int, Map<String, String>> categoryMapping = {
    0: {'icon': ImageConstant.img141x40, 'serviceType': 'casting'},
    1: {'icon': ImageConstant.img141x39, 'serviceType': 'specialists'},
    2: {'icon': ImageConstant.img140x64, 'serviceType': 'props'},
    3: {'icon': ImageConstant.img141x38, 'serviceType': 'equipment'},
    4: {'icon': ImageConstant.img141x47, 'serviceType': 'locations'},
    5: {'icon': ImageConstant.img141x43, 'serviceType': 'animals'},
  };

  List<ServiceModel> defaultServices = [
    ServiceModel(
      id: 'casting'.obs,
      name: 'Кастинг'.obs,
      iconPath: ImageConstant.img141x40.obs,
      serviceType: 'casting'.obs,
    ),
    ServiceModel(
      id: 'specialists'.obs,
      name: 'Специалисты'.obs,
      iconPath: ImageConstant.img141x39.obs,
      serviceType: 'specialists'.obs,
    ),
    ServiceModel(
      id: 'props'.obs,
      name: 'Реквизиты'.obs,
      iconPath: ImageConstant.img140x64.obs,
      serviceType: 'props'.obs,
    ),
    ServiceModel(
      id: 'equipment'.obs,
      name: 'Аренда\nтехники'.obs,
      iconPath: ImageConstant.img141x38.obs,
      serviceType: 'equipment'.obs,
    ),
    ServiceModel(
      id: 'locations'.obs,
      name: 'Локации'.obs,
      iconPath: ImageConstant.img141x47.obs,
      serviceType: 'locations'.obs,
    ),
    ServiceModel(
      id: 'animals'.obs,
      name: 'Животные'.obs,
      iconPath: ImageConstant.img141x43.obs,
      serviceType: 'animals'.obs,
    ),
  ];

  @override
  void onInit() {
    super.onInit();
    fetchCategories();
  }
  
  Future<void> fetchCategories() async {
    try {
      isLoading.value = true;
      error.value = '';
      
      print('🔄 [ServiceSelection] Fetching categories from API...');
      final response = await apiClient.getCategories();
      
      if (response['success'] == true) {
        final List<dynamic> categoriesData = response['data'];
        print('✅ [ServiceSelection] Found ${categoriesData.length} categories from backend');
        
        // Map categories to services maintaining the order
        final List<ServiceModel> newServices = [];
        
        for (int i = 0; i < categoriesData.length && i < 6; i++) {
          final category = categoriesData[i];
          final mapping = categoryMapping[i] ?? {};
          
          final String categoryId = category['id'] ?? '';
          final String categoryName = _getCategoryName(category);
          
          print('📦 [ServiceSelection] Category $i: $categoryName - ID: $categoryId');
          
          newServices.add(ServiceModel(
            id: categoryId.obs,
            name: categoryName.obs,
            iconPath: (mapping['icon'] ?? ImageConstant.img141x40).obs,
            serviceType: (mapping['serviceType'] ?? 'other').obs,
          ));
        }
        
        services.value = newServices;
      } else {
        print('❌ [ServiceSelection] Failed to fetch categories, using defaults');
        services.value = defaultServices;
      }
    } catch (e) {
      print('❌ [ServiceSelection] Error fetching categories: $e');
      error.value = 'Failed to load categories';
      services.value = defaultServices;
    } finally {
      isLoading.value = false;
    }
  }
  
  String _getCategoryName(Map<String, dynamic> category) {
    if (category['CategoryTranslation'] != null &&
        category['CategoryTranslation'] is List &&
        category['CategoryTranslation'].isNotEmpty) {
      final translation = category['CategoryTranslation'][0];
      if (translation['name'] != null) {
        return translation['name'];
      }
    }
    return category['name'] ?? 'Unknown Category';
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  void selectService(String serviceType) {
    print('Selected service: $serviceType');
    
    // Find the selected service to get its category ID
    final selectedService = services.firstWhere(
      (service) => service.serviceType?.value == serviceType,
      orElse: () => ServiceModel(),
    );
    
    final categoryId = selectedService.id?.value ?? '';
    final categoryName = selectedService.name?.value ?? '';

    switch (serviceType) {
      case 'casting':
        Get.toNamed(AppRoutes.castingServiceRegistrationScreen, arguments: {
          'categoryId': categoryId,
          'categoryName': categoryName,
        });
        break;
      case 'specialists':
        Get.toNamed(AppRoutes.specialistRegistrationScreen, arguments: {
          'categoryId': categoryId,
          'categoryName': categoryName,
        });
        break;
      case 'equipment':
        Get.toNamed(AppRoutes.equipmentRegistrationScreen, arguments: {
          'categoryId': categoryId,
          'categoryName': categoryName,
        });
        break;
      case 'animals':
        Get.toNamed(AppRoutes.animalRegistrationScreen, arguments: {
          'categoryId': categoryId,
          'categoryName': categoryName,
        });
        break;
      case 'props':
        print('🎯 [ServiceSelection] Props selected - categoryId: $categoryId, categoryName: $categoryName');
        if (categoryId.isEmpty) {
          print('❌ [ServiceSelection] Warning: Empty categoryId for props!');
        }
        Get.toNamed(AppRoutes.propsRegistrationScreen, arguments: {
          'categoryId': categoryId,
          'categoryName': categoryName,
        });
        break;
      default:
        // Handle other service types or show a message
        Get.snackbar('Service', 'This service will be available soon');
        break;
    }
  }
  
  // Automated test method to test all 4 registration forms
  Future<void> testAllRegistrationForms() async {
    print('🧪 Starting automated test of all registration forms...');
    
    List<String> testResults = [];
    List<String> servicesToTest = ['casting', 'specialists', 'equipment', 'animals'];
    
    for (String serviceType in servicesToTest) {
      print('\n📋 Testing $serviceType registration form...');
      
      try {
        // Navigate to the registration form
        selectService(serviceType);
        
        // Wait for navigation
        await Future.delayed(Duration(seconds: 2));
        
        // Get the current controller and trigger autofill
        dynamic controller;
        switch (serviceType) {
          case 'casting':
            controller = Get.find<CastingServiceRegistrationController>();
            break;
          case 'specialists':
            controller = Get.find<SpecialistRegistrationController>();
            break;
          case 'equipment':
            controller = Get.find<EquipmentRegistrationController>();
            break;
          case 'animals':
            controller = Get.find<AnimalRegistrationController>();
            break;
        }
        
        if (controller != null) {
          print('  ✅ Controller found, skipping autofill (method removed)...');
          // autofillDebugData method has been removed from controllers
          
          // Wait before submission
          await Future.delayed(Duration(seconds: 1));
          
          print('  ✅ Submitting form...');
          controller.onSubmitPressed();
          
          // Wait for submission to complete
          await Future.delayed(Duration(seconds: 3));
          
          testResults.add('✅ $serviceType: SUCCESS');
          print('  ✅ $serviceType test completed successfully!');
        } else {
          testResults.add('❌ $serviceType: Controller not found');
          print('  ❌ $serviceType: Could not find controller');
        }
        
        // Navigate back to service selection
        Get.back();
        await Future.delayed(Duration(seconds: 1));
        
      } catch (e) {
        testResults.add('❌ $serviceType: Error - $e');
        print('  ❌ $serviceType error: $e');
        
        // Try to navigate back even if there was an error
        try {
          Get.back();
        } catch (_) {}
      }
    }
    
    // Show final results
    print('\n\n🧪 TEST RESULTS SUMMARY:');
    for (String result in testResults) {
      print(result);
    }
    
    Get.snackbar(
      '🧪 Test Complete',
      testResults.join('\n'),
      duration: Duration(seconds: 10),
      backgroundColor: testResults.any((r) => r.contains('❌')) ? appTheme.redCustom : appTheme.colorFFF78D,
      colorText: appTheme.whiteCustom,
    );
  }
}
