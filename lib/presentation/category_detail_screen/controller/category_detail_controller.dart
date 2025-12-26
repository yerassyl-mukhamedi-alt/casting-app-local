import 'package:flutter/material.dart';
import '../../../core/app_export.dart';
import '../../../data/apiClient/api_client.dart';
import '../models/category_detail_model.dart';
import '../../home_screen/controller/home_controller.dart'; // For CityModel

class CategoryDetailController extends GetxController {
  final ApiClient apiClient = Get.find<ApiClient>();
  
  // Category data
  Rx<CategoryDetailModel?> categoryDetail = Rx<CategoryDetailModel?>(null);
  RxBool isLoading = false.obs;
  RxString error = ''.obs;
  
  // Category info from navigation
  String categoryId = '';
  String categoryName = '';
  String? cityId;
  String? cityName;
  
  // City dropdown functionality
  RxList<CityModel> cities = <CityModel>[].obs;
  Rx<CityModel?> selectedCity = Rx<CityModel?>(null);
  RxBool showCityDropdown = false.obs;
  RxBool isLoadingCities = false.obs;
  
  @override
  void onInit() {
    super.onInit();
    
    // Get arguments from navigation
    final arguments = Get.arguments;
    if (arguments != null) {
      categoryId = arguments['categoryId'] ?? '';
      categoryName = arguments['categoryName'] ?? '';
      cityId = arguments['cityId'];
      cityName = arguments['cityName'];
      
      // Set initial selected city
      if (cityId != null && cityName != null) {
        selectedCity.value = CityModel(id: cityId!, name: cityName!);
      }
      
      print('🟢 [CategoryDetail] Received cityId: $cityId');
      print('🟢 [CategoryDetail] Received cityName: $cityName');
    }
    
    // Fetch cities for dropdown
    _fetchCities();
    
    if (categoryId.isNotEmpty) {
      fetchCategoryDetails();
    }
  }
  
  Future<void> _fetchCities() async {
    try {
      isLoadingCities.value = true;
      
      // Fetch regions with country=KZ filter
      final result = await apiClient.getRegions(country: 'KZ');

      if (result['success'] == true && result['data'] != null) {
        final dynamic responseData = result['data'];
        List<dynamic> regionsData = [];

        if (responseData is Map && responseData['data'] != null) {
          regionsData = responseData['data'] as List;
        } else if (responseData is List) {
          regionsData = responseData;
        }

        if (regionsData.isNotEmpty) {
          // Convert regions to CityModel list
          cities.value = regionsData.map((region) {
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
                // Fallback to Uzbek or first available
                final uzTranslation = translations.firstWhere(
                  (t) => t['language'] == 'uz',
                  orElse: () => translations.isNotEmpty ? translations[0] : null,
                );
                if (ruTranslation != null) {
                  regionName = ruTranslation['name'] ?? 'Unknown';
                }
              }
            }
            
            return CityModel(
              id: region['id']?.toString() ?? '',
              name: regionName,
            );
          }).toList();
          
          // Sort cities - Almaty first, then Astana, then Shymkent
          cities.sort((a, b) {
            final aName = a.name.toLowerCase();
            final bName = b.name.toLowerCase();

            if (aName.contains('almaty') || aName.contains('алматы')) return -1;
            if (bName.contains('almaty') || bName.contains('алматы')) return 1;
            if (aName.contains('astana') || aName.contains('астана')) return -1;
            if (bName.contains('astana') || bName.contains('астана')) return 1;
            if (aName.contains('shymkent') || aName.contains('шымкент')) return -1;
            if (bName.contains('shymkent') || bName.contains('шымкент')) return 1;
            return a.name.compareTo(b.name);
          });
          
          // Set default city if none selected
          if (selectedCity.value == null && cities.isNotEmpty) {
            selectedCity.value = cities.first;
            cityId = cities.first.id;
            cityName = cities.first.name;
          }
        }
      }
    } catch (e) {
      print('❌ [CategoryDetail] Error fetching cities: $e');
    } finally {
      isLoadingCities.value = false;
    }
  }
  
  void toggleCityDropdown() {
    showCityDropdown.value = !showCityDropdown.value;
  }
  
  void selectCity(CityModel city) {
    selectedCity.value = city;
    cityId = city.id;
    cityName = city.name;
    showCityDropdown.value = false;
    
    // Optionally refresh data with new city filter
    // fetchCategoryDetails();
  }
  
  Future<void> fetchCategoryDetails() async {
    try {
      isLoading.value = true;
      error.value = '';
      
      final response = await apiClient.getCategoryDetails(categoryId);
      
      if (response['success'] == true) {
        final data = response['data'];
        print('🔍 [CategoryDetail] Raw API response data: $data');
        print('🔍 [CategoryDetail] Data keys: ${data.keys.toList()}');
        print('🔍 [CategoryDetail] Subcategory field: ${data['subcategory']}');
        
        categoryDetail.value = CategoryDetailModel.fromJson(data);
        
        print('🔍 [CategoryDetail] Parsed category: ${categoryDetail.value?.name}');
        print('🔍 [CategoryDetail] Parsed subcategories count: ${categoryDetail.value?.subcategory?.length ?? 0}');
        
        if (categoryDetail.value?.subcategory != null) {
          for (int i = 0; i < categoryDetail.value!.subcategory!.length; i++) {
            final subcat = categoryDetail.value!.subcategory![i];
            print('🔍 [CategoryDetail] Subcategory $i: ${subcat.name} (${subcat.servicesGroup?.length ?? 0} service groups)');
          }
        }
      } else {
        error.value = response['error'] ?? 'Failed to load category details';
        
        // Check if it's a 404 error for non-UUID category IDs
        if (categoryId.length < 30) { // Simple IDs like 'casting' are short
          error.value = 'Category data not available. The categories need to be fetched from the backend with real IDs.';
        }
      }
    } catch (e) {
      print('Error fetching category details: $e');
      print('Error type: ${e.runtimeType}');
      print('Category ID: $categoryId');
      error.value = 'Failed to load category details: ${e.toString()}';
    } finally {
      isLoading.value = false;
    }
  }
  
  void toggleSubcategory(SubcategoryModel subcategory) {
    subcategory.isExpanded.value = !subcategory.isExpanded.value;
  }
  
  void onServiceGroupTap(ServiceGroupModel serviceGroup) {
    print('🟡 [ServiceGroup] Tapped: ${serviceGroup.name}');
    print('🟡 [ServiceGroup] Passing cityId: $cityId');
    print('🟡 [ServiceGroup] Passing cityName: $cityName');
    
    // Navigate to services list for this service group
    Get.toNamed(AppRoutes.serviceListScreen, arguments: {
      'serviceGroupId': serviceGroup.id,
      'serviceGroupName': serviceGroup.name,
      'categoryId': categoryId,
      'subcategoryId': serviceGroup.subcategoryId,
      'cityId': cityId,
      'cityName': cityName,
    });
  }
  
  // Get the display name for service group (removing prefixes)
  String getServiceGroupDisplayName(String? fullName) {
    if (fullName == null || fullName.isEmpty) return '';
    
    // Split by hyphen and take the last part
    final parts = fullName.split('-');
    return parts.last.trim();
  }
}