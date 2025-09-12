import 'package:flutter/material.dart';

import '../../../core/app_export.dart';
import '../../../data/apiClient/api_client.dart';
import '../models/service_card_model.dart';

class ServiceListController extends GetxController {
  final ApiClient apiClient = Get.find<ApiClient>();
  late TextEditingController searchController;

  RxList<ServiceCardModel> services = <ServiceCardModel>[].obs;
  
  // Navigation parameters
  String serviceGroupId = '';
  String serviceGroupName = '';
  String categoryId = '';
  String subcategoryId = '';
  RxString searchQuery = ''.obs;
  RxBool isLoading = false.obs;
  RxString error = ''.obs;
  
  // Add flag for "my services" mode
  bool isMyServicesMode = false;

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
      isMyServicesMode = arguments['isMyServices'] ?? false;
    }
    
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
        print('🔍 [ServiceList] Fetching services for group: $serviceGroupId');
        final response = await apiClient.getServicesByGroupId(serviceGroupId);
        
        if (response['success'] == true) {
          final data = response['data'];
          print('🔍 [ServiceList] Services response: $data');
          
          if (data['services'] != null) {
            final List<dynamic> servicesData = data['services'];
            final List<ServiceCardModel> newServices = servicesData.map((serviceJson) {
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
        return 'от ${parsedPrice.toString()} UZS';
      }
      return price;
    }
    if (price is int) {
      return 'от ${price.toString()} UZS';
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
    return 'Опыт не указан';
  }
  
  String _formatLocation(Map<String, dynamic> serviceJson) {
    final List<String> locationParts = [];
    
    if (serviceJson['city'] != null) {
      locationParts.add(serviceJson['city'].toString());
    }
    if (serviceJson['category'] != null) {
      locationParts.add(serviceJson['category'].toString());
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
          price: 'от 3 000 000 UZS'.obs,
          experience: 'Опыт: 4 года'.obs,
          location: 'Ташкент / Киноактёр'.obs,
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
}
