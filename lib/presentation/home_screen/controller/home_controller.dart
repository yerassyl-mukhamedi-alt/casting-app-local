import 'dart:convert';
import 'dart:math';
import 'dart:async';
import 'package:flutter/material.dart';

import '../../../core/app_export.dart';
import '../../../core/auth/auth_guard.dart';
import '../../../data/apiClient/api_client.dart';
import '../../../data/models/service_model.dart';
import '../models/blog_article_model.dart';
import '../models/category_model.dart';
import '../models/offer_model.dart';
import '../models/banner_model.dart';

// Simple city model
class CityModel {
  final String id;
  final String name;
  
  CityModel({required this.id, required this.name});
}

class HomeController extends GetxController {
  TextEditingController? searchController;
  final ApiClient _apiClient = ApiClient();

  RxList<CategoryModel> categories = <CategoryModel>[].obs;
  RxList<OfferModel> offers = <OfferModel>[].obs;
  RxList<BlogArticleModel> articles = <BlogArticleModel>[].obs;
  RxList<ServiceModel> randomServices = <ServiceModel>[].obs;
  
  // Loading states
  RxBool isLoadingCategories = false.obs;
  RxString categoriesError = ''.obs;
  RxList<BannerModel> banners = <BannerModel>[].obs;
  RxList<String> userFavorites = <String>[].obs; // List of service IDs that are favorited
  RxString searchQuery = ''.obs;
  RxBool isLoadingServices = false.obs;
  RxString servicesError = ''.obs;
  RxString apiResponse = ''.obs;
  RxBool isTestLoading = false.obs;
  RxBool isLoadingAdvices = false.obs;
  
  // Search functionality
  RxList<dynamic> searchResults = <dynamic>[].obs;
  RxBool isSearching = false.obs;
  RxBool showSearchDropdown = false.obs;
  Timer? _searchDebounce;
  
  // Location functionality
  RxList<dynamic> locations = <dynamic>[].obs;
  RxString selectedLocation = 'Алматы'.obs;
  RxString selectedLocationId = ''.obs; // Store the city ID
  RxBool isLoadingLocations = false.obs;
  RxBool showLocationDropdown = false.obs;
  
  // City dropdown functionality
  RxList<CityModel> cities = <CityModel>[].obs;
  Rx<CityModel?> selectedCity = Rx<CityModel?>(null);
  RxString advicesError = ''.obs;
  RxBool isLoadingBanners = false.obs;
  RxString bannersError = ''.obs;
  RxBool isLoadingFavorites = false.obs;

  @override
  void onInit() {
    super.onInit();

    // Removed auth check - it's handled by route guards
    // This was causing navigation loops after Google sign-in

    // Always initialize a new searchController in onInit
    searchController = TextEditingController();
    _initializeData();
  }

  @override
  void onClose() {
    // Properly dispose the searchController
    searchController?.dispose();
    searchController = null;
    _searchDebounce?.cancel();
    super.onClose();
  }

  void _initializeData() {
    // Fetch cities for dropdown
    _fetchCities();
    
    // REMOVED: Don't initialize with hardcoded categories
    // Let _fetchCategories() load them from API with proper translations
    // categories.value = [];

    // Fetch user favorites first
    _fetchUserFavorites();

    // Fetch banners from API
    _fetchBanners();

    // Fetch services from API
    _fetchServices();

    // Fetch advices from API
    _fetchAdvices();
    
    // Fetch categories from API
    _fetchCategories();
  }

  Future<void> _fetchServices() async {
    try {
      isLoadingServices.value = true;
      servicesError.value = '';
      
      // Check if we have a token and userId
      final token = _apiClient.getToken();
      final userId = _apiClient.getUserId();
      print('🔍 [HomeController] Current token: ${token != null ? 'Present' : 'Missing'}');
      print('🔍 [HomeController] Current userId: ${userId ?? 'Missing'}');
      
      // Fetch promoted services for the current offers section
      // Include cityId if a location is selected
      final Map<String, dynamic> params = {
        'page': 1,
        'limit': 10,
      };
      
      print('🏙️ [Services] Fetching with cityId: "${selectedLocationId.value}" (${selectedLocationId.value.isEmpty ? "EMPTY - will fetch ALL" : "filtering by city"})');
      print('🏙️ [Services] City name: "${selectedLocation.value}"');
      
      // TEMPORARILY DISABLED: Don't filter by city on home screen to show all services
      // Only filter when navigating through categories
      // if (selectedLocationId.value.isNotEmpty) {
      //   params['cityId'] = selectedLocationId.value;
      // }
      
      final result = await _apiClient.getPromotions(
        page: params['page'],
        limit: params['limit'],
        cityId: null, // Always fetch all services on home screen
        // cityId: selectedLocationId.value.isNotEmpty ? selectedLocationId.value : null,
      );
      print('📊 [HomeController] Promotions API Response: $result');
      print('🔍 [HomeController] Success check: ${result['success']}');
      print('🔍 [HomeController] Has data: ${result['data'] != null}');
      
      if (result['success'] == true) {
        final data = result['data'];
        print('🔍 [HomeController] Data: $data');
        final servicesList = data['services'] as List<dynamic>? ?? [];
        print('✅ [HomeController] Found ${servicesList.length} services');
        
        // Convert API response to OfferModel instances
        offers.value = servicesList.map((service) {
          final rating = service['rating'] != null 
              ? double.tryParse(service['rating'].toString()) ?? 0.0 
              : 0.0;
          final reviewCount = service['reviewsCount'] ?? 0;
          
          // Use the first image from images array, photos array, or default image
          String imageUrl = ImageConstant.imgMask;
          if (service['image'] != null && service['image'].toString().isNotEmpty) {
            imageUrl = service['image'].toString();
          } else if (service['images'] != null && (service['images'] as List).isNotEmpty) {
            imageUrl = (service['images'] as List)[0].toString();
          } else if (service['photos'] != null && (service['photos'] as List).isNotEmpty) {
            imageUrl = (service['photos'] as List)[0].toString();
          }
          
          final serviceId = service['id'].toString();
          
          // Get promotion level from the service data and map to level name
          final promotionLevelNum = service['promotionLevel'];
          String? promotionLevel;
          if (promotionLevelNum != null) {
            switch (promotionLevelNum) {
              case 1:
                promotionLevel = 'BASIC';
                break;
              case 2:
                promotionLevel = 'PREMIUM';
                break;
              case 3:
                promotionLevel = 'VIP';
                break;
            }
          }
          
          return OfferModel(
            id: serviceId.obs,
            title: (service['title'] ?? '').toString().obs,
            price: '${service['price'] ?? 0} тенге/смена'.obs,
            subtitle: (service['description'] ?? '').toString().length > 50 
                ? '${(service['description'] ?? '').toString().substring(0, 50)}...'.obs
                : (service['description'] ?? '').toString().obs,
            location: (service['author'] ?? 'город: неизвестен').toString().obs,
            rating: rating.obs,
            reviewCount: '$reviewCount отзывов'.obs,
            imagePath: imageUrl.obs,
            isFavorite: userFavorites.contains(serviceId).obs,
            promotionLevel: promotionLevel?.obs,
          );
        }).toList();
        
        // If no services, show default message
        if (offers.isEmpty) {
          servicesError.value = 'Нет доступных услуг';
        }
      } else {
        print('❌ [HomeController] API Error: ${result['error']}');
        servicesError.value = result['error'] ?? 'Ошибка загрузки услуг';
        // Keep some default data for demo purposes
        _loadDefaultServices();
      }
    } catch (e) {
      print('❌ [HomeController] Exception fetching services: $e');
      servicesError.value = 'Ошибка загрузки услуг';
      // Load default services as fallback
      _loadDefaultServices();
    } finally {
      isLoadingServices.value = false;
    }
  }

  void _loadDefaultServices() {
    // Check if it's an auth error
    if (servicesError.value.contains('Unauthorized') || servicesError.value.contains('Token missing')) {
      servicesError.value = 'Войдите, чтобы просмотреть услуги';
      offers.value = [];
    } else {
      offers.value = [
        OfferModel(
            id: 'demo1'.obs,
            title: 'Услуга недоступна'.obs,
            price: '—'.obs,
            subtitle: 'Проверьте подключение к серверу'.obs,
            location: '—'.obs,
            rating: 0.0.obs,
            reviewCount: '0 отзывов'.obs,
            imagePath: ImageConstant.imgMask.obs,
            isFavorite: false.obs),
      ];
    }
  }

  Future<void> _fetchAdvices() async {
    try {
      isLoadingAdvices.value = true;
      advicesError.value = '';
      
      print('🔍 [HomeController] Fetching advices...');
      
      final result = await _apiClient.getAdvices(
        page: 1,
        limit: 10,
        // Remove type filter to get all content types
        // Remove isFeatured filter to get all advices
      );
      print('📊 [HomeController] Advices API Response: $result');
      
      if (result['success'] == true) {
        final data = result['data'];
        final advicesList = data['advices'] as List<dynamic>? ?? [];
        print('✅ [HomeController] Found ${advicesList.length} advices');
        
        // Convert API response to BlogArticleModel instances
        articles.value = advicesList.map((advice) {
          return BlogArticleModel(
            id: (advice['id'] ?? '').toString().obs,
            title: (advice['title'] ?? '').toString().obs,
            excerpt: (advice['excerpt'] ?? '').toString().obs,
            content: (advice['content'] ?? '').toString().obs,
            imageUrl: (advice['imageUrl'] ?? ImageConstant.imgMask).toString().obs,
            type: (advice['type'] ?? 'ADVICE').toString().obs,
            publishedAt: (advice['publishedAt'] ?? '').toString().obs,
            isFeatured: ((advice['isFeatured'] ?? false) as bool).obs,
          );
        }).toList();
        
        // If no advices, show default message
        if (articles.isEmpty) {
          advicesError.value = 'Нет доступных советов';
        }
      } else {
        print('❌ [HomeController] Advices API Error: ${result['error']}');
        advicesError.value = result['error'] ?? 'Ошибка загрузки советов';
        articles.value = []; // Clear any existing data
      }
    } catch (e) {
      print('❌ [HomeController] Exception fetching advices: $e');
      advicesError.value = 'Ошибка загрузки советов';
      articles.value = [];
    } finally {
      isLoadingAdvices.value = false;
    }
  }

  void onSearchChanged(String query) {
    searchQuery.value = query;
    
    // Cancel previous debounce timer
    _searchDebounce?.cancel();
    
    if (query.isEmpty) {
      searchResults.clear();
      showSearchDropdown.value = false;
      return;
    }
    
    // Show dropdown and searching state
    showSearchDropdown.value = true;
    isSearching.value = true;
    
    // Debounce search to avoid too many API calls
    _searchDebounce = Timer(const Duration(milliseconds: 300), () {
      _performSearch(query);
    });
  }
  
  Future<void> _performSearch(String query) async {
    try {
      isSearching.value = true;
      
      // Search through services with cityId filter if selected
      final response = await _apiClient.getServices(
        search: query,
        limit: 10,
        cityId: selectedLocationId.value.isNotEmpty ? selectedLocationId.value : null,
      );
      
      if (response['success'] == true) {
        final data = response['data'];
        List<dynamic> services = [];
        
        if (data is Map && data['services'] != null) {
          services = data['services'];
        }
        
        searchResults.value = services.map((service) {
          // Handle image URL - could be string or array
          String? imageUrl;
          if (service['images'] != null) {
            if (service['images'] is List && (service['images'] as List).isNotEmpty) {
              imageUrl = service['images'][0];
            } else if (service['images'] is String) {
              imageUrl = service['images'];
            }
          }
          
          // Add base URL if image is relative path
          if (imageUrl != null && !imageUrl.startsWith('http')) {
            imageUrl = 'http://94.131.82.54:15030/$imageUrl';
          }
          
          return {
            'id': service['id'],
            'title': service['title'] ?? 'Unknown Service',
            'price': service['price'],
            'type': 'service',
            'category': service['category']?['name'] ?? '',
            'image': imageUrl,
          };
        }).toList();
        
        // Also search through categories if query matches
        final matchingCategories = categories.where((category) {
          final title = category.title?.value.toLowerCase() ?? '';
          return title.contains(query.toLowerCase());
        }).map((category) {
          return {
            'id': category.id?.value,
            'title': category.title?.value,
            'type': 'category',
            'image': category.imagePath?.value,
          };
        }).toList();
        
        // Combine results
        searchResults.value = [...matchingCategories, ...searchResults];
      }
    } catch (e) {
      print('Error performing search: $e');
      searchResults.clear();
    } finally {
      isSearching.value = false;
    }
  }
  
  void onSearchResultTap(Map<String, dynamic> result) {
    // Clear search
    searchController?.clear();
    searchQuery.value = '';
    showSearchDropdown.value = false;
    searchResults.clear();
    
    // Navigate based on type
    if (result['type'] == 'service') {
      Get.toNamed(AppRoutes.serviceDetailScreen, arguments: {
        'serviceId': result['id'],
      });
    } else if (result['type'] == 'category') {
      onCategoryTap(categories.firstWhere(
        (cat) => cat.id?.value == result['id'],
      ));
    }
  }
  
  void clearSearch() {
    searchController?.clear();
    searchQuery.value = '';
    showSearchDropdown.value = false;
    searchResults.clear();
  }

  Future<void> _fetchCategories() async {
    try {
      isLoadingCategories.value = true;
      categoriesError.value = '';
      
      print('🔄 [HomeController] Fetching categories from API...');
      
      final result = await _apiClient.getCategories();
      
      if (result['success'] == true) {
        final List<dynamic> categoriesList = result['data']; // Direct array
        
        print('✅ [HomeController] Found ${categoriesList.length} categories from backend');
        
        // Map categories dynamically with proper translation handling
        categories.value = categoriesList.asMap().entries.map((entry) {
          final index = entry.key;
          final cat = entry.value;
          
          final categoryName = _getCategoryName(cat);
          final categoryId = cat['id'].toString();
          
          print('📦 Category $index: $categoryName - ID: $categoryId');
          
          return CategoryModel(
            id: categoryId.obs,
            title: categoryName.obs,
            imagePath: _getCategoryImageByIndex(index).obs,
          );
        }).toList();
      } else {
        print('❌ [HomeController] Failed to fetch categories: ${result['error']}');
        categoriesError.value = result['error'] ?? 'Failed to load categories';
      }
    } catch (e) {
      print('❌ [HomeController] Error fetching categories: $e');
      categoriesError.value = 'Error loading categories';
    } finally {
      isLoadingCategories.value = false;
    }
  }
  
  // Helper to get translated name
  String _getCategoryName(Map<String, dynamic> category) {
    // Debug: log the category structure
    print('🔍 [Category] Raw category data: $category');
    
    // Try multiple possible translation structures
    
    // 1. Try CategoryTranslation array (old structure)
    if (category['CategoryTranslation'] != null &&
        category['CategoryTranslation'] is List &&
        category['CategoryTranslation'].isNotEmpty) {
      final translation = category['CategoryTranslation'][0];
      if (translation['name'] != null) {
        print('✅ [Category] Found name in CategoryTranslation: ${translation['name']}');
        return translation['name'];
      }
    }
    
    // 2. Try translations object with language codes
    if (category['translations'] != null && category['translations'] is Map) {
      final translations = category['translations'] as Map;
      // Try Russian first
      if (translations['ru'] != null) {
        print('✅ [Category] Found Russian translation: ${translations['ru']}');
        return translations['ru'];
      }
      // Fallback to Uzbek
      if (translations['uz'] != null) {
        print('✅ [Category] Found Uzbek translation: ${translations['uz']}');
        return translations['uz'];
      }
    }

    // 3. Try nameRu field first, then nameUz
    if (category['nameRu'] != null) {
      print('✅ [Category] Found nameRu field: ${category['nameRu']}');
      return category['nameRu'];
    }
    if (category['nameUz'] != null) {
      print('✅ [Category] Found nameUz field: ${category['nameUz']}');
      return category['nameUz'];
    }
    
    // 4. Fallback to direct name field
    if (category['name'] != null) {
      print('⚠️ [Category] Using fallback name field: ${category['name']}');
      return category['name'];
    }
    
    return 'Unknown Category';
  }
  
  // Helper to get image by index to maintain order
  String _getCategoryImageByIndex(int index) {
    switch (index) {
      case 0: return ImageConstant.imgCastings;
      case 1: return ImageConstant.imgImagePlaceholderNew;
      case 2: return ImageConstant.imgImagePlaceholderNew1;
      case 3: return ImageConstant.imgImagePlaceholderNew2;
      case 4: return ImageConstant.imgImagePlaceholderNew3;
      case 5: return ImageConstant.imgImagePlaceholderNew4;
      default: return ImageConstant.imgImagePlaceholderNew;
    }
  }

  void onCategoryTap(CategoryModel category) {
    // Handle category selection
    print('🔵 [Navigation] Category tapped: ${category.title!.value}');
    print('🔵 [Navigation] Selected city: ${selectedCity.value?.name} (ID: ${selectedCity.value?.id})');
    
    // Navigate to category detail screen with city filtering
    Get.toNamed(AppRoutes.categoryDetailScreen, arguments: {
      'categoryId': category.id!.value,
      'categoryName': category.title!.value,
      'cityId': selectedCity.value?.id,
      'cityName': selectedCity.value?.name,
    });
  }

  void onOfferTap(OfferModel offer) {
    // Navigate to service detail screen
    final serviceId = offer.id!.value;
    print('Offer tapped: ${offer.title!.value}, ID: $serviceId');
    Get.toNamed(AppRoutes.serviceDetailScreen, parameters: {'id': serviceId});
  }

  Future<void> toggleFavorite(OfferModel offer) async {
    final serviceId = offer.id!.value;
    final isFavorite = offer.isFavorite!.value;
    
    print('🔄 [HomeController] Toggling favorite for service: $serviceId, current state: $isFavorite');
    
    try {
      if (isFavorite) {
        // Remove from favorites
        final result = await _apiClient.removeFromFavorites(serviceId);
        if (result['success'] == true) {
          userFavorites.remove(serviceId);
          offer.isFavorite!.value = false;
          offers.refresh();
          print('✅ [HomeController] Removed from favorites: $serviceId');
          
          // Show success message
          Get.snackbar(
            'Muvaffaqiyat',
            'Sevimlilardan o\'chirildi',
            backgroundColor: Colors.green,
            colorText: Colors.white,
            duration: Duration(seconds: 2),
          );
        } else {
          print('❌ [HomeController] Failed to remove from favorites: ${result['error']}');
          
          // If favorites feature is not implemented, use local storage only
          if (result['error'].toString().contains('not implemented') || 
              result['error'].toString().contains('not available')) {
            userFavorites.remove(serviceId);
            offer.isFavorite!.value = false;
            offers.refresh();
            
            Get.snackbar(
              'Уведомление',
              'Удалено из локального избранного (сервер в разработке)',
              backgroundColor: Colors.orange,
              colorText: Colors.white,
              duration: Duration(seconds: 3),
            );
          } else {
            // Show error message to user
            Get.snackbar(
              'Ошибка',
              'Ошибка удаления из избранного: ${result['error']}',
              backgroundColor: Colors.red,
              colorText: Colors.white,
            );
          }
        }
      } else {
        // Add to favorites
        final result = await _apiClient.addToFavorites(serviceId);
        if (result['success'] == true) {
          userFavorites.add(serviceId);
          offer.isFavorite!.value = true;
          offers.refresh();
          print('✅ [HomeController] Added to favorites: $serviceId');

          // Show success message
          Get.snackbar(
            'Успешно',
            'Добавлено в избранное',
            backgroundColor: Colors.green,
            colorText: Colors.white,
            duration: Duration(seconds: 2),
          );
        } else {
          print('❌ [HomeController] Failed to add to favorites: ${result['error']}');

          // If favorites feature is not implemented, use local storage only
          if (result['error'].toString().contains('not implemented') ||
              result['error'].toString().contains('not available')) {
            userFavorites.add(serviceId);
            offer.isFavorite!.value = true;
            offers.refresh();

            Get.snackbar(
              'Уведомление',
              'Добавлено в локальное избранное (сервер в разработке)',
              backgroundColor: Colors.orange,
              colorText: Colors.white,
              duration: Duration(seconds: 3),
            );
          } else {
            // Show error message to user
            Get.snackbar(
              'Ошибка',
              'Ошибка добавления в избранное: ${result['error']}',
              backgroundColor: Colors.red,
              colorText: Colors.white,
            );
          }
        }
      }
    } catch (e) {
      print('❌ [HomeController] Exception toggling favorite: $e');
      Get.snackbar(
        'Ошибка',
        'Неожиданная ошибка: ${e.toString()}',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  void onArticleTap(BlogArticleModel article) {
    // Handle article selection
    print('Article tapped: ${article.title!.value}');
  }

  Future<void> _fetchBanners() async {
    try {
      isLoadingBanners.value = true;
      bannersError.value = '';
      
      print('🔍 [HomeController] Fetching banners...');
      print('🔗 [HomeController] API Base URL: ${ApiClient.baseUrl}');
      
      final result = await _apiClient.getActiveBanners();
      print('📊 [HomeController] Banners API Response: $result');
      print('📊 [HomeController] Full response data: ${jsonEncode(result)}');
      
      if (result['success'] == true) {
        final data = result['data'];

        // Handle different response formats:
        // 1. Direct array: [...]
        // 2. Wrapped in object: { banners: [...] }
        List<dynamic> bannersList = [];
        if (data is List) {
          bannersList = data;
        } else if (data is Map) {
          bannersList = data['banners'] as List<dynamic>? ?? [];
        }

        print('✅ [HomeController] Found ${bannersList.length} banners');
        print('📋 [HomeController] Banner data: ${jsonEncode(bannersList)}');

        // Convert API response to BannerModel instances
        banners.value = bannersList.map((banner) {
          print('🔄 [HomeController] Processing banner: ${banner['title']}');
          return BannerModel.fromJson(banner);
        }).toList();
        
        // Sort banners by order
        banners.sort((a, b) => (a.order?.value ?? 0).compareTo(b.order?.value ?? 0));
        
        print('✅ [HomeController] Final banners count: ${banners.length}');
        
        // If no banners, set empty message
        if (banners.isEmpty) {
          bannersError.value = 'Нет доступных баннеров';
        }
      } else {
        print('❌ [HomeController] Banners API Error: ${result['error']}');
        bannersError.value = result['error'] ?? 'Ошибка загрузки баннеров';
        banners.value = []; // Clear any existing data
      }
    } catch (e, stackTrace) {
      print('❌ [HomeController] Exception fetching banners: $e');
      print('📍 [HomeController] Stack trace: $stackTrace');
      bannersError.value = 'Ошибка загрузки баннеров: ${e.toString()}';
      banners.value = [];
    } finally {
      isLoadingBanners.value = false;
    }
  }

  void onBannerTap(BannerModel banner) {
    // Handle banner tap - navigate to the link if available
    final link = banner.link?.value ?? '';
    if (link.isNotEmpty) {
      if (link.startsWith('/')) {
        // Internal navigation
        Get.toNamed(link);
      } else {
        // External link or other handling
        print('Banner link: $link');
      }
    }
  }

  Future<void> _fetchUserFavorites() async {
    try {
      isLoadingFavorites.value = true;
      
      print('🔍 [HomeController] Fetching user favorites...');
      
      final result = await _apiClient.getUserFavorites(
        page: 1,
        limit: 100, // Get enough to cover all favorites
      );
      
      print('📊 [HomeController] Favorites API Response: $result');
      
      if (result['success'] == true) {
        final data = result['data'];
        
        // Check if data is directly a list (as shown in the logs)
        List<dynamic> favoritesList;
        if (data is List) {
          favoritesList = data;
        } else if (data is Map && data['favorites'] != null) {
          favoritesList = data['favorites'] as List<dynamic>;
        } else {
          favoritesList = [];
        }
        
        // Extract service IDs from favorites
        userFavorites.value = favoritesList.map((favorite) {
          // The API returns 'id' not 'serviceId'
          return favorite['id'].toString();
        }).toList();
        
        print('✅ [HomeController] Found ${userFavorites.length} user favorites');
        print('📋 [HomeController] Favorite service IDs: $userFavorites');
      } else {
        print('❌ [HomeController] Failed to fetch favorites: ${result['error']}');
        userFavorites.value = [];
      }
    } catch (e) {
      print('❌ [HomeController] Exception fetching favorites: $e');
      userFavorites.value = [];
    } finally {
      isLoadingFavorites.value = false;
    }
  }

  // Refresh services
  Future<void> refreshServices() async {
    await _fetchServices();
  }

  // Refresh all data
  Future<void> refreshAllData() async {
    await _fetchUserFavorites();
    await _fetchServices();
    await _fetchAdvices();
    await _fetchBanners();
  }

  // Test fetch services button
  Future<void> testFetchServices() async {
    try {
      isTestLoading.value = true;
      apiResponse.value = 'Loading...';
      
      final result = await _apiClient.getServices(
        page: 1,
        limit: 10,
      );
      
      // Convert response to pretty JSON string
      const encoder = JsonEncoder.withIndent('  ');
      apiResponse.value = encoder.convert(result);
      
    } catch (e) {
      apiResponse.value = 'Error: ${e.toString()}';
    } finally {
      isTestLoading.value = false;
    }
  }

  // Random service generation data
  final List<String> serviceNames = [
    'Александр Петров - Фотограф',
    'Мария Иванова - Визажист',
    'Студия "АртФильм" - Видеосъемка',
    'Елена Смирнова - Стилист',
    'Дмитрий Козлов - Оператор',
    'Анна Волкова - Гример',
    'Сергей Николаев - Звукорежиссер',
    'Ольга Белова - Костюмер',
    'Павел Морозов - Режиссер',
    'Наталья Соколова - Продюсер',
    'Иван Лебедев - Монтажер',
    'Екатерина Новикова - Хореограф',
  ];
  
  final List<String> serviceDescriptions = [
    'Профессиональная фотосъемка для кино и рекламы',
    'Макияж для съемок, показов и мероприятий',
    'Полный цикл видеопроизводства',
    'Подбор образов и стилизация',
    'Съемка на профессиональное оборудование',
    'Грим для театра и кино',
    'Запись и обработка звука',
    'Создание и подбор костюмов',
    'Режиссура клипов и рекламы',
    'Организация съемочного процесса',
    'Профессиональный монтаж видео',
    'Постановка танцев и движений',
  ];
  
  final List<String> serviceCategories = [
    'Фотография',
    'Визаж',
    'Видеосъемка',
    'Стиль',
    'Операторская работа',
    'Грим',
    'Звук',
    'Костюмы',
    'Режиссура',
    'Продюсирование',
    'Монтаж',
    'Хореография',
  ];
  
  Future<void> _fetchLocations() async {
    try {
      isLoadingLocations.value = true;
      
      // Fetch only Uzbekistan regions
      final response = await _apiClient.getRegions(country: 'KZ');
      
      print('📍 [Locations] API Response success: ${response['success']}');
      print('📍 [Locations] API Response has data: ${response['data'] != null}');
      
      if (response['success'] == true && response['data'] != null) {
        final data = response['data'];
        print('📍 [Locations] Raw data type: ${data.runtimeType}');
        
        List<Map<String, dynamic>> allCities = [];
        
        if (data is List) {
          print('📍 [Locations] Processing ${data.length} regions');
          
          // Extract cities from each region
          for (var region in data) {
            if (region['cities'] != null && region['cities'] is List) {
              print('📍 [Locations] Region has ${region['cities'].length} cities');
              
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
                  'translations': city['translations'], // Keep translations for backward compatibility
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
          
          locations.value = allCities;
          print('📍 [Locations] Loaded ${allCities.length} cities');
          
          // Debug: Print first few cities to check their IDs
          if (allCities.length > 0) {
            print('📍 [Locations] First city: ${allCities[0]}');
            if (allCities.length > 1) {
              print('📍 [Locations] Second city: ${allCities[1]}');
            }
          }
          
          // Check the structure of the first item
          if (data.isNotEmpty) {
            print('📍 [Locations] First location structure: ${data[0]}');
            print('📍 [Locations] First location keys: ${data[0].keys.toList()}');
            
            // Check if 'name' field exists or if it's in translations
            final firstLocation = data[0];
            String? locationName;
            
            // Try to get name from translations first (for current language)
            if (firstLocation['translations'] != null) {
              final lang = _apiClient.currentLanguage; // Get current language from ApiClient
              locationName = firstLocation['translations'][lang] ?? 
                             firstLocation['translations']['ru'] ?? 
                             firstLocation['name'];
            } else {
              locationName = firstLocation['name'];
            }
            
            print('📍 [Locations] First location name: $locationName');
          }
          
          // Set default to Tashkent if available from the extracted cities
          Map<String, dynamic>? tashkent;
          try {
            tashkent = allCities.firstWhere(
              (city) {
                final name = city['name']?.toString() ?? '';
                return name.contains('Ташкент');
              },
            );
          } catch (e) {
            // If Tashkent not found, use first city if available
            if (allCities.isNotEmpty) {
              tashkent = allCities[0];
            }
          }
          
          if (tashkent != null) {
            selectedLocation.value = tashkent['name'] ?? 'Toshkent sh.';
            selectedLocationId.value = tashkent['id']?.toString() ?? '';
            print('📍 [Locations] Default city set to: ${selectedLocation.value} (ID: ${selectedLocationId.value})');
          }
        } else {
          print('⚠️ [Locations] Data is not a List, it is: ${data.runtimeType}');
          print('⚠️ [Locations] Data content: $data');
        }
      } else {
        print('⚠️ [Locations] API call failed or no data');
        print('⚠️ [Locations] Error: ${response['error']}');
      }
    } catch (e) {
      print('❌ [Locations] Error fetching locations: $e');
      print('❌ [Locations] Stack trace: ${StackTrace.current}');
      // Don't use fake IDs - leave empty if API fails
      locations.value = [];
      selectedLocation.value = 'Select city';
      selectedLocationId.value = '';
    } finally {
      isLoadingLocations.value = false;
    }
  }
  
  void toggleLocationDropdown() {
    showLocationDropdown.value = !showLocationDropdown.value;
    print('🔄 [Dropdown] Toggled: ${showLocationDropdown.value}');
    print('🔄 [Dropdown] Cities count: ${cities.length}');
    if (cities.isEmpty && !isLoadingLocations.value) {
      print('🔄 [Dropdown] No cities loaded, fetching...');
      _fetchCities();
    }
  }
  
  void selectLocation(dynamic location) {
    // Use the name field that we set when parsing cities
    selectedLocation.value = location['name'] ?? 'Toshkent sh.';
    selectedLocationId.value = location['id']?.toString() ?? '';
    showLocationDropdown.value = false;
    
    // Update selectedCity for the new dropdown
    if (location is Map) {
      selectedCity.value = CityModel(
        id: location['id']?.toString() ?? '',
        name: location['name'] ?? 'Unknown',
      );
    }
    
    // Don't refresh services on home screen - only use city filter in category navigation
    print('📍 [Location] Selected: ${selectedLocation.value} (ID: ${selectedLocationId.value})');
    // _fetchServices(); // DISABLED: Don't refresh on city change
  }
  
  Future<void> _fetchCities() async {
    try {
      print('🔄 [Cities] Fetching Uzbekistan regions...');
      isLoadingLocations.value = true;
      
      // Fetch regions with country=KZ filter
      final result = await _apiClient.getRegions(country: 'KZ');
      print('🔄 [Cities] API response: ${result['success']}');
      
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
          print('🔄 [Cities] Found ${regionsData.length} regions');
          
          // Convert regions to CityModel list (treating regions as cities for simplicity)
          cities.value = regionsData.map((region) {
            // Get the name in the current language (ru preferred, then uz, then en)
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
            
            return CityModel(
              id: region['id']?.toString() ?? '',
              name: regionName,
            );
          }).toList();
          
          print('✅ [Cities] Loaded ${cities.length} regions as cities');
          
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

          // Set default city to first (should be Almaty after sorting)
          if (cities.isNotEmpty) {
            selectedCity.value = cities.first;
            selectedLocation.value = cities.first.name;
            selectedLocationId.value = cities.first.id;
          }
        } else {
          print('⚠️ [Cities] Unexpected API response structure');
          _loadFallbackCities();
        }
      } else {
        print('❌ [Cities] API request failed');
        _loadFallbackCities();
      }
    } catch (e) {
      print('❌ [Cities] Error fetching cities: $e');
      _loadFallbackCities();
    } finally {
      isLoadingLocations.value = false;
    }
  }
  
  
  void _loadFallbackCities() {
    print('🔄 [Cities] Loading fallback Kazakhstan cities');
    // Using city names as IDs for better backend compatibility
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

    // Set default
    if (cities.isNotEmpty) {
      selectedCity.value = cities.first;
      selectedLocation.value = cities.first.name;
      selectedLocationId.value = cities.first.id;
    }
  }

  // Fallback Uzbekistan cities (kept for future use)
  List<CityModel> _getUzbekistanFallbackCities() {
    return [
      CityModel(id: 'Toshkent', name: 'Toshkent'),
      CityModel(id: 'Samarqand', name: 'Samarqand'),
      CityModel(id: 'Buxoro', name: 'Buxoro'),
      CityModel(id: 'Xiva', name: 'Xiva'),
      CityModel(id: 'Andijon', name: 'Andijon'),
      CityModel(id: 'Namangan', name: 'Namangan'),
      CityModel(id: 'Farg\'ona', name: 'Farg\'ona'),
      CityModel(id: 'Qarshi', name: 'Qarshi'),
      CityModel(id: 'Guliston', name: 'Guliston'),
      CityModel(id: 'Termiz', name: 'Termiz'),
      CityModel(id: 'Navoiy', name: 'Navoiy'),
      CityModel(id: 'Jizzax', name: 'Jizzax'),
      CityModel(id: 'Nukus', name: 'Nukus'),
      CityModel(id: 'Urganch', name: 'Urganch'),
      CityModel(id: 'Qo\'qon', name: 'Qo\'qon'),
    ];
  }
  
  final List<String> serviceImages = [
    ImageConstant.imgImagePlaceholder,
    ImageConstant.imgImagePlaceholder1,
    ImageConstant.imgImagePlaceholder2,
    ImageConstant.imgImagePlaceholder3,
    ImageConstant.imgImagePlaceholder4,
    ImageConstant.imgImagePlaceholder5,
    ImageConstant.imgImagePlaceholder6,
    ImageConstant.imgImagePlaceholder7,
    ImageConstant.imgImagePlaceholder8,
    ImageConstant.imgImagePlaceholder9,
    ImageConstant.imgImagePlaceholder10,
    ImageConstant.imgImagePlaceholder11,
  ];

  Future<void> generateRandomServices() async {
    print('Generating random services...');
    
    // Show loading
    Get.dialog(
      Center(
        child: Container(
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircularProgressIndicator(color: appTheme.colorFFFF7A),
              SizedBox(height: 16),
              Text('Создание услуг...', style: TextStyle(fontSize: 16)),
            ],
          ),
        ),
      ),
      barrierDismissible: false,
    );
    
    final random = Random();
    final List<ServiceModel> newServices = [];
    int successCount = 0;
    int failCount = 0;
    
    // List to store available category/subcategory/serviceGroup combinations
    final List<Map<String, dynamic>> availableOptions = [];
    
    // Fetch real categories, subcategories and service groups from backend
    try {
      print('📋 Fetching categories from backend...');
      final categoriesResult = await _apiClient.getCategories();
      
      if (categoriesResult['success'] == true && categoriesResult['data'] != null) {
        final List<dynamic> categoriesList = categoriesResult['data'];
        print('✅ Found ${categoriesList.length} categories');
        
        // Process multiple categories to get more options
        for (var i = 0; i < categoriesList.length && i < 3; i++) {
          final category = categoriesList[i];
          final categoryId = category['id'].toString();
          final categoryName = _getCategoryName(category);
          
          print('🔍 Processing category: $categoryName ($categoryId)');
          
          // Fetch subcategories for this category
          final categoryDetailResult = await _apiClient.getCategoryById(categoryId);
          if (categoryDetailResult['success'] == true && 
              categoryDetailResult['data'] != null &&
              categoryDetailResult['data']['subcategories'] != null) {
            
            final subcategories = categoryDetailResult['data']['subcategories'] as List;
            print('  📦 Found ${subcategories.length} subcategories');
            
            // Process multiple subcategories
            for (var j = 0; j < subcategories.length && j < 3; j++) {
              final subcategory = subcategories[j];
              final subcategoryId = subcategory['id'].toString();
              final subcategoryName = subcategory['name'] ?? 'Subcategory';
              
              print('    🔍 Processing subcategory: $subcategoryName ($subcategoryId)');
              
              // Fetch service groups for this subcategory
              final serviceGroupsResult = await _apiClient.getServiceGroupsBySubcategory(subcategoryId);
              
              if (serviceGroupsResult['success'] == true && serviceGroupsResult['data'] != null) {
                final serviceGroups = serviceGroupsResult['data'] is List 
                    ? serviceGroupsResult['data'] as List
                    : [serviceGroupsResult['data']];
                    
                print('      ✅ Found ${serviceGroups.length} service groups');
                
                // Add each service group as an option
                for (var serviceGroup in serviceGroups) {
                  final serviceGroupId = serviceGroup['id'].toString();
                  final serviceGroupName = serviceGroup['name'] ?? 'Service Group';
                  
                  availableOptions.add({
                    'categoryId': categoryId,
                    'categoryName': categoryName,
                    'subcategoryId': subcategoryId,
                    'subcategoryName': subcategoryName,
                    'serviceGroupId': serviceGroupId,
                    'serviceGroupName': serviceGroupName,
                  });
                  
                  // Limit total options to prevent too many
                  if (availableOptions.length >= 20) break;
                }
              } else {
                print('      ⚠️ No service groups found, using fallback IDs');
                // Fallback: add some options with hardcoded service group IDs
                for (var k = 1; k <= 3; k++) {
                  availableOptions.add({
                    'categoryId': categoryId,
                    'categoryName': categoryName,
                    'subcategoryId': subcategoryId,
                    'subcategoryName': subcategoryName,
                    'serviceGroupId': k.toString(),
                    'serviceGroupName': 'Service Group $k',
                  });
                }
              }
              
              if (availableOptions.length >= 20) break;
            }
          }
          
          if (availableOptions.length >= 20) break;
        }
        
        print('📊 Created ${availableOptions.length} valid category hierarchies');
      }
    } catch (e) {
      print('❌ Error fetching categories: $e');
    }
    
    // If still no options, use completely hardcoded values as fallback
    if (availableOptions.isEmpty) {
      print('⚠️ Using fallback hardcoded IDs...');
      
      // These need to be replaced with actual valid IDs from your database
      availableOptions.addAll([
        {
          'categoryId': '1',
          'categoryName': 'Category 1',
          'subcategoryId': '1', 
          'subcategoryName': 'Subcategory 1',
          'serviceGroupId': '1',
          'serviceGroupName': 'Service Group 1',
        },
        {
          'categoryId': '1',
          'categoryName': 'Category 1',
          'subcategoryId': '1',
          'subcategoryName': 'Subcategory 1', 
          'serviceGroupId': '2',
          'serviceGroupName': 'Service Group 2',
        },
      ]);
    }
    
    if (availableOptions.isEmpty) {
      Get.back(); // Close loading dialog
      Get.snackbar(
        'Ошибка',
        'Не найдены полные данные категорий. Убедитесь, что в базе есть категории, подкатегории и группы услуг.',
        backgroundColor: Colors.red,
        colorText: Colors.white,
        duration: Duration(seconds: 3),
      );
      return;
    }
    
    print('📊 Found ${availableOptions.length} complete category hierarchies');
    
    List<int> usedServiceIndices = [];
    for (int i = 0; i < 4; i++) {
      // Pick a random service name
      int serviceIndex;
      do {
        serviceIndex = random.nextInt(serviceNames.length);
      } while (usedServiceIndices.contains(serviceIndex));
      usedServiceIndices.add(serviceIndex);
      
      // Pick a random complete hierarchy (category-subcategory-serviceGroup)
      final hierarchy = availableOptions[random.nextInt(availableOptions.length)];
      
      // Prepare service data for backend with all required fields
      final serviceData = {
        'title': serviceNames[serviceIndex],
        'description': serviceDescriptions[serviceIndex],
        'categoryId': hierarchy['categoryId'],
        'subcategoryId': hierarchy['subcategoryId'],
        'serviceGroupId': hierarchy['serviceGroupId'], // Now including serviceGroupId
        'price': random.nextInt(4500) + 500,
        'location': locations[random.nextInt(locations.length)],
        'isAvailable': true,
        'images': [serviceImages[random.nextInt(serviceImages.length)]],
      };
      
      print('📦 Service ${i+1}: ${hierarchy['categoryName']} → ${hierarchy['subcategoryName']} → ${hierarchy['serviceGroupName']}');
      
      try {
        // Create service in backend
        print('📤 Creating service ${i+1}/4: ${serviceData['title']}');
        final result = await _apiClient.createService(serviceData);
        
        if (result['success'] == true && result['data'] != null) {
          final createdService = result['data'];
          
          // Create ServiceModel from backend response
          final service = ServiceModel(
            id: createdService['id'].toString(),
            title: createdService['title'] ?? serviceNames[serviceIndex],
            description: createdService['description'] ?? serviceDescriptions[serviceIndex],
            category: '${hierarchy['categoryName']} → ${hierarchy['subcategoryName']} → ${hierarchy['serviceGroupName']}',
            price: double.tryParse((createdService['price'] ?? serviceData['price']).toString()) ?? 0.0,
            rating: random.nextDouble() * 1.5 + 3.5,
            imageUrl: createdService['images'] != null && createdService['images'].isNotEmpty 
                ? createdService['images'][0] 
                : serviceImages[random.nextInt(serviceImages.length)],
            location: createdService['location'] ?? locations[random.nextInt(locations.length)],
            reviewsCount: 0,
            isAvailable: createdService['isAvailable'] ?? true,
          );
          
          newServices.add(service);
          successCount++;
          print('✅ Service created successfully: ${service.title}');
        } else {
          failCount++;
          print('❌ Failed to create service: ${result['error']}');
        }
      } catch (e) {
        failCount++;
        print('❌ Error creating service: $e');
      }
    }
    
    // Close loading dialog
    Get.back();
    
    // Update local list
    randomServices.clear();
    randomServices.addAll(newServices);
    
    // Show result message
    if (successCount > 0) {
      Get.snackbar(
        'Успешно',
        'Создано услуг: $successCount${failCount > 0 ? ', Ошибок: $failCount' : ''}',
        backgroundColor: Colors.green,
        colorText: Colors.white,
        duration: Duration(seconds: 3),
      );
      
      // Refresh the main services list to show new services
      await refreshServices();
    } else {
      Get.snackbar(
        'Ошибка',
        'Не удалось создать услуги. Проверьте подключение к серверу.',
        backgroundColor: Colors.red,
        colorText: Colors.white,
        duration: Duration(seconds: 3),
      );
    }
    
    print('Generated ${newServices.length} services in backend');
  }
  
  void onRandomServiceTap(ServiceModel service) {
    // Navigate to service detail screen with the service ID
    print('Random service tapped: ${service.title}, ID: ${service.id}');
    Get.toNamed(AppRoutes.serviceDetailScreen, 
      parameters: {'id': service.id},
      arguments: {
        'serviceData': service.toJson(),
        'fromRandomServices': true,
      }
    );
  }
}
