import 'package:flutter/material.dart';

import '../../../core/app_export.dart';
import '../../../data/apiClient/api_client.dart';
import '../models/service_card_model.dart';
import '../../home_screen/controller/home_controller.dart'; // For CityModel

class ServiceListController extends GetxController {
  final ApiClient apiClient = ApiClient();
  late TextEditingController searchController;

  RxList<ServiceCardModel> services = <ServiceCardModel>[].obs;
  
  // Navigation parameters
  String serviceGroupId = '';
  String serviceGroupName = '';
  String categoryId = '';
  String subcategoryId = '';
  String? cityId;
  String? cityName;
  RxString searchQuery = ''.obs;
  RxBool isLoading = false.obs;
  RxString error = ''.obs;
  
  // Add flag for "my services" mode
  bool isMyServicesMode = false;
  
  // City dropdown functionality
  RxList<CityModel> cities = <CityModel>[].obs;
  Rx<CityModel?> selectedCity = Rx<CityModel?>(null);
  RxBool showCityDropdown = false.obs;
  RxBool isLoadingCities = false.obs;

  @override
  void onInit() {
    super.onInit();
    searchController = TextEditingController();
    
    // Get navigation arguments
    final arguments = Get.arguments;
    if (arguments != null) {
      serviceGroupId = arguments['serviceGroupId'] ?? '';
      serviceGroupName = arguments['serviceGroupName'] ?? '';
      categoryId = arguments['categoryId'] ?? '';
      subcategoryId = arguments['subcategoryId'] ?? '';
      cityId = arguments['cityId'];
      cityName = arguments['cityName'];
      isMyServicesMode = arguments['isMyServices'] ?? false;
      
      // Don't set initial city filter - show all services by default
      // Users can use the dropdown to filter if needed
      selectedCity.value = null;

      // Clear the city filter that was passed from home screen
      cityId = null;
      cityName = null;
      
      print('🔴 [ServiceList] Received cityId: $cityId');
      print('🔴 [ServiceList] ServiceGroupId: $serviceGroupId');
    }
    
    // Load cities for dropdown (using hardcoded database IDs)
    _loadFallbackCities();

    fetchServices();
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }

  Future<void> fetchServices() async {
    try {
      isLoading.value = true;
      error.value = '';
      
      if (isMyServicesMode) {
        // Fetch current user's services
        print('🔍 [ServiceList] Fetching my services...');
        final response = await apiClient.getMyServices();
        
        if (response['success'] == true) {
          final data = response['data'];
          print('🔍 [ServiceList] My services response: $data');
          
          // Handle the response which is likely an array directly
          List<dynamic> servicesData = [];
          if (data is List) {
            servicesData = data;
          } else if (data is Map && data['services'] != null) {
            servicesData = data['services'];
          }
          
          final List<ServiceCardModel> newServices = servicesData.map((serviceJson) {
            // Debug for my services
            if (servicesData.indexOf(serviceJson) == 0) {
              print('🔍 [MyServices] First service has location: ${serviceJson['location']}');
            }
            
            return ServiceCardModel(
              id: serviceJson['id']?.toString().obs ?? ''.obs,
              name: serviceJson['title']?.toString().obs ?? 'Unknown Service'.obs,
              price: _formatPrice(serviceJson['price']).obs,
              experience: _formatExperience(serviceJson).obs,
              location: _formatLocation(serviceJson).obs,
              rating: '0.0'.obs, // Default rating
              reviews: '(0 Reviews)'.obs, // Default reviews
              imagePath: _getImagePath(serviceJson).obs,
              isFavorite: Rx<bool>(serviceJson['isFavorite'] ?? false),
            );
          }).toList();
          
          services.value = newServices;
          print('✅ [ServiceList] Loaded ${newServices.length} my services');
        } else {
          error.value = response['error'] ?? 'Failed to load my services';
          print('❌ [ServiceList] Error: ${error.value}');
        }
      } else if (serviceGroupId.isNotEmpty) {
        // Don't filter by city initially - show all services
        // User can then use the dropdown to filter
        print('🔍 [ServiceList] Fetching services for group: $serviceGroupId');
        print('🔍 [ServiceList] Initial load - not filtering by city to show all services');

        final response = await apiClient.getServicesByGroupId(
          serviceGroupId,
          cityId: null // Don't filter initially
        );
        
        if (response['success'] == true) {
          final data = response['data'];
          print('🔍 [ServiceList] Services response: $data');
          
          if (data['services'] != null) {
            final List<dynamic> servicesData = data['services'];
            final List<ServiceCardModel> newServices = servicesData.map((serviceJson) {
              // Debug: log first service to see available fields
              if (servicesData.indexOf(serviceJson) == 0) {
                print('🔍 [ServiceList] First service data: $serviceJson');
                print('🔍 [ServiceList] Location field: ${serviceJson['location']}');
                print('🔍 [ServiceList] Address field: ${serviceJson['address']}');
              }
              
              return ServiceCardModel(
                id: serviceJson['id']?.toString().obs ?? ''.obs,
                name: serviceJson['title']?.toString().obs ?? 'Unknown Service'.obs,
                price: _formatPrice(serviceJson['price']).obs,
                experience: _formatExperience(serviceJson).obs,
                location: _formatLocation(serviceJson).obs,
                rating: '0.0'.obs, // Default rating
                reviews: '(0 Reviews)'.obs, // Default reviews
                imagePath: _getImagePath(serviceJson).obs,
                isFavorite: Rx<bool>(false),
              );
            }).toList();
            
            services.value = newServices;
            print('✅ [ServiceList] Loaded ${newServices.length} services');
          } else {
            services.value = [];
            print('ℹ️ [ServiceList] No services found in response');
          }
        } else {
          error.value = response['error'] ?? 'Failed to load services';
          print('❌ [ServiceList] Error: ${error.value}');
        }
      } else {
        print('⚠️ [ServiceList] No serviceGroupId provided, loading sample data');
        _loadSampleServices();
      }
    } catch (e) {
      print('❌ [ServiceList] Exception: $e');
      error.value = 'Failed to load services: ${e.toString()}';
    } finally {
      isLoading.value = false;
    }
  }
  
  String _formatPrice(dynamic price) {
    if (price == null) return 'Price not specified';
    if (price is String) {
      final parsedPrice = int.tryParse(price);
      if (parsedPrice != null) {
        return 'от ${parsedPrice.toString()} тенге';
      }
      return price;
    }
    if (price is int) {
      return 'от ${price.toString()} тенге';
    }
    return price.toString();
  }
  
  String _formatExperience(Map<String, dynamic> serviceJson) {
    // Try to extract experience from various possible fields
    if (serviceJson['experience'] != null) {
      return 'Опыт: ${serviceJson['experience']}';
    }
    if (serviceJson['years_experience'] != null) {
      return 'Опыт: ${serviceJson['years_experience']} лет';
    }
    return ''; // Return empty string instead of "Опыт не указан"
  }
  
  String _formatLocation(Map<String, dynamic> serviceJson) {
    final List<String> locationParts = [];
    
    // Check for location field (city name)
    if (serviceJson['location'] != null && serviceJson['location'].toString().isNotEmpty) {
      locationParts.add(serviceJson['location'].toString());
    } else if (serviceJson['address'] != null && serviceJson['address'].toString().isNotEmpty) {
      locationParts.add(serviceJson['address'].toString());
    } else if (serviceJson['city'] != null && serviceJson['city'].toString().isNotEmpty) {
      locationParts.add(serviceJson['city'].toString());
    }
    
    // Add category if available
    if (serviceJson['category'] != null && serviceJson['category'] is Map) {
      final categoryName = serviceJson['category']['name'];
      if (categoryName != null) {
        locationParts.add(categoryName.toString());
      }
    }
    
    return locationParts.isNotEmpty ? locationParts.join(' / ') : 'Локация не указана';
  }
  
  String _getImagePath(Map<String, dynamic> serviceJson) {
    if (serviceJson['image'] != null) {
      return serviceJson['image'].toString();
    }
    if (serviceJson['images'] != null && serviceJson['images'] is List && serviceJson['images'].isNotEmpty) {
      return serviceJson['images'][0].toString();
    }
    return ImageConstant.imgMask; // Default image
  }
  
  void _loadSampleServices() {
    services.value = [
      ServiceCardModel(
          id: '1'.obs,
          name: 'Пример Примеров'.obs,
          price: 'от 3 000 000 тенге'.obs,
          experience: 'Опыт: 4 года'.obs,
          location: 'Алматы / Киноактёр'.obs,
          rating: '3.4'.obs,
          reviews: '( 11.3K Reviews )'.obs,
          imagePath: ImageConstant.imgMask.obs,
          isFavorite: Rx<bool>(false)),
    ];
  }

  void onSearchChanged(String query) {
    searchQuery.value = query;
    // TODO: Implement search filtering
  }

  void onServiceCardTap(ServiceCardModel service) {
    Get.toNamed(AppRoutes.serviceDetailScreen, parameters: {'id': service.id!.value});
  }

  void onFavoriteTap(ServiceCardModel service) async {
    // Toggle favorite state optimistically
    service.isFavorite!.value = !(service.isFavorite!.value ?? false);
    
    try {
      if (service.isFavorite!.value) {
        // Add to favorites
        print('🔍 [ServiceList] Adding to favorites: ${service.id!.value}');
        final response = await apiClient.addToFavorites(service.id!.value);
        
        if (response['success'] != true) {
          // Revert on failure
          service.isFavorite!.value = false;
          Get.snackbar(
            'Ошибка',
            response['error'] ?? 'Не удалось добавить в избранное',
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.red,
            colorText: Colors.white,
          );
        } else {
          Get.snackbar(
            'Успешно',
            'Добавлено в избранное',
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: appTheme.greenCustom,
            colorText: Colors.white,
            duration: Duration(seconds: 1),
          );
        }
      } else {
        // Remove from favorites
        print('🔍 [ServiceList] Removing from favorites: ${service.id!.value}');
        final response = await apiClient.removeFromFavorites(service.id!.value);
        
        if (response['success'] != true) {
          // Revert on failure
          service.isFavorite!.value = true;
          Get.snackbar(
            'Ошибка',
            response['error'] ?? 'Не удалось удалить из избранного',
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.red,
            colorText: Colors.white,
          );
        } else {
          Get.snackbar(
            'Успешно',
            'Удалено из избранного',
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: appTheme.greenCustom,
            colorText: Colors.white,
            duration: Duration(seconds: 1),
          );
        }
      }
    } catch (e) {
      // Revert on error
      service.isFavorite!.value = !service.isFavorite!.value;
      print('❌ [ServiceList] Favorite error: $e');
      Get.snackbar(
        'Ошибка',
        'Произошла ошибка при обновлении избранного',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  void onShowMoreTap() {
    // Implement load more functionality
    print('Show more services');
  }
  
  Future<void> _fetchCities() async {
    try {
      isLoadingCities.value = true;
      print('🔍 [ServiceList] Starting to fetch cities...');

      // Fetch regions with country=KZ filter
      final result = await apiClient.getRegions(country: 'KZ');
      print('🔍 [ServiceList] Regions API result: $result');

      if (result['success'] == true && result['data'] != null) {
        final dynamic responseData = result['data'];
        List<dynamic> regionsData = [];

        if (responseData is Map && responseData['data'] != null) {
          regionsData = responseData['data'] as List;
        } else if (responseData is List) {
          regionsData = responseData;
        }

        if (regionsData.isNotEmpty) {
          print('🔍 [ServiceList] Found ${regionsData.length} regions');
          print('🔍 [ServiceList] First region data: ${regionsData.first}');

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
                  (t) => t['language'] == 'ru',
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
          
          print('🔍 [ServiceList] Parsed ${cities.length} cities');
          for (var city in cities) {
            print('🔍 [ServiceList] City: ${city.name} (ID: ${city.id})');
          }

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
          
          // Don't set a default city automatically - let user choose
          // This ensures all services are shown when no city is selected
        } else {
          // No regions found, use fallback
          _loadFallbackCities();
        }
      } else {
        // API failed, use fallback
        print('❌ [ServiceList] API request failed, loading fallback cities');
        _loadFallbackCities();
      }
    } catch (e) {
      print('❌ [ServiceList] Error fetching cities: $e');
      _loadFallbackCities();
    } finally {
      isLoadingCities.value = false;
    }
  }

  void _loadFallbackCities() {
    print('🔄 [ServiceList] Loading Kazakhstan fallback cities');
    cities.value = [
      CityModel(id: 'Almaty', name: 'Алматы'),
      CityModel(id: 'Astana', name: 'Астана'),
      CityModel(id: 'Shymkent', name: 'Шымкент'),
      CityModel(id: 'Karaganda', name: 'Караганда'),
      CityModel(id: 'Aktobe', name: 'Актобе'),
      CityModel(id: 'Taraz', name: 'Тараз'),
      CityModel(id: 'Pavlodar', name: 'Павлодар'),
      CityModel(id: 'Ust-Kamenogorsk', name: 'Усть-Каменогорск'),
      CityModel(id: 'Semey', name: 'Семей'),
      CityModel(id: 'Atyrau', name: 'Атырау'),
      CityModel(id: 'Kostanay', name: 'Костанай'),
      CityModel(id: 'Kyzylorda', name: 'Кызылорда'),
      CityModel(id: 'Oral', name: 'Уральск'),
      CityModel(id: 'Petropavlovsk', name: 'Петропавловск'),
      CityModel(id: 'Aktau', name: 'Актау'),
      CityModel(id: 'Temirtau', name: 'Темиртау'),
      CityModel(id: 'Turkestan', name: 'Туркестан'),
    ];

    print('✅ [ServiceList] Loaded ${cities.length} fallback cities');
  }
  
  void toggleCityDropdown() {
    showCityDropdown.value = !showCityDropdown.value;
    print('🔽 [ServiceList] City dropdown toggled: ${showCityDropdown.value}');
    print('🔽 [ServiceList] Available cities: ${cities.length}');
  }
  
  void selectCity(CityModel? city) {
    selectedCity.value = city;
    if (city != null) {
      cityId = city.id;
      cityName = city.name;
      print('🏙️ [ServiceList] Selected city: ${city.name} (ID: ${city.id})');
    } else {
      // When "All cities" is selected
      cityId = null;
      cityName = null;
      print('🏙️ [ServiceList] Selected: All cities (no filter)');
    }
    showCityDropdown.value = false;

    // Re-fetch services with the selected city filter
    _fetchServicesWithFilter();
  }

  Future<void> _fetchServicesWithFilter() async {
    try {
      isLoading.value = true;
      error.value = '';

      if (serviceGroupId.isNotEmpty) {
        print('🔍 [ServiceList] Re-fetching services with city filter: $cityId');

        // Pass the cityId for filtering (or null for all cities)
        final response = await apiClient.getServicesByGroupId(
          serviceGroupId,
          cityId: cityId
        );

        if (response['success'] == true) {
          final data = response['data'];

          if (data['services'] != null) {
            final List<dynamic> servicesData = data['services'];
            final List<ServiceCardModel> newServices = servicesData.map((serviceJson) {
              return ServiceCardModel(
                id: serviceJson['id']?.toString().obs ?? ''.obs,
                name: serviceJson['title']?.toString().obs ?? 'Unknown Service'.obs,
                price: _formatPrice(serviceJson['price']).obs,
                experience: _formatExperience(serviceJson).obs,
                location: _formatLocation(serviceJson).obs,
                rating: '0.0'.obs,
                reviews: '(0 Reviews)'.obs,
                imagePath: _getImagePath(serviceJson).obs,
                isFavorite: Rx<bool>(false),
              );
            }).toList();

            services.value = newServices;
            print('✅ [ServiceList] Loaded ${newServices.length} services with filter');
          } else {
            services.value = [];
            print('ℹ️ [ServiceList] No services found with filter');
          }
        } else {
          error.value = response['error'] ?? 'Failed to load services';
          print('❌ [ServiceList] Error: ${error.value}');
        }
      }
    } catch (e) {
      print('❌ [ServiceList] Exception: $e');
      error.value = 'Failed to load services: ${e.toString()}';
    } finally {
      isLoading.value = false;
    }
  }
}
