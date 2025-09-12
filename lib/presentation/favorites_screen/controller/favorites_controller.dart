import 'package:flutter/material.dart';
import '../../../core/app_export.dart';
import '../../../data/apiClient/api_client.dart';
import '../models/favorite_item_model.dart';

class FavoritesController extends GetxController {
  final ApiClient apiClient = Get.find<ApiClient>();
  
  RxList<FavoriteItemModel> favorites = <FavoriteItemModel>[].obs;
  RxBool isLoading = false.obs;
  RxInt currentPage = 1.obs;
  RxInt totalPages = 1.obs;
  RxInt total = 0.obs;
  final int limit = 10;
  
  @override
  void onInit() {
    super.onInit();
    loadFavorites();
  }
  
  Future<void> loadFavorites({bool isRefresh = false}) async {
    if (isRefresh) {
      currentPage.value = 1;
      favorites.clear();
    }
    
    if (isLoading.value) return;
    if (currentPage.value > totalPages.value && !isRefresh) return;
    
    try {
      isLoading.value = true;
      
      final response = await apiClient.getUserFavorites(
        page: currentPage.value,
        limit: limit,
      );
      
      // Check if the API call was successful
      if (response['success'] == false) {
        // Check if it's a 404 error (endpoint not implemented)
        if (response['error']?.toString().contains('not available') == true ||
            response['error']?.toString().contains('not implemented') == true) {
          // Show empty state instead of error for unimplemented features
          favorites.clear();
          return;
        }
        throw response['error'] ?? 'Failed to load favorites';
      }
      
      final data = response['data'] ?? response;
      
      // Check if data is an array (simple list format) or object (paginated format)
      if (data is List) {
        // Simple array format from backend
        final List<dynamic> favoritesData = data;
        final newFavorites = favoritesData
            .map((item) => FavoriteItemModel(
              id: item['favoriteId']?.toString() ?? item['id']?.toString(),
              serviceId: item['serviceId']?.toString() ?? item['id']?.toString(),
              service: ServiceModel(
                id: item['serviceId']?.toString() ?? item['id']?.toString(),
                title: item['title'],
                price: item['price'] is String ? int.tryParse(item['price']) : item['price'],
                imageUrl: item['image'] ?? item['imageUrl'],
                user: UserModel(name: item['author'] ?? item['userName']),
              ),
            ))
            .toList();
        
        if (isRefresh) {
          favorites.value = newFavorites;
        } else {
          favorites.addAll(newFavorites);
        }
        
        // Disable pagination for simple array response
        totalPages.value = 1;
        currentPage.value = 2;
      } else if (data['favorites'] != null) {
        // Paginated format
        final List<dynamic> favoritesData = data['favorites'];
        final newFavorites = favoritesData
            .map((item) => FavoriteItemModel.fromJson(item))
            .toList();
        
        if (isRefresh) {
          favorites.value = newFavorites;
        } else {
          favorites.addAll(newFavorites);
        }
        
        total.value = data['total'] ?? 0;
        totalPages.value = data['totalPages'] ?? 1;
        currentPage.value++;
      }
    } catch (e) {
      print('Error loading favorites: $e');
      print('Error type: ${e.runtimeType}');
      if (e is Map && e['error'] != null) {
        print('Error message: ${e['error']}');
      }
      Get.snackbar(
        'Error',
        'Failed to load favorites: ${e.toString()}',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: appTheme.colorFF8080,
        colorText: appTheme.whiteCustom,
        duration: Duration(seconds: 3),
      );
    } finally {
      isLoading.value = false;
    }
  }
  
  Future<void> toggleFavorite(FavoriteItemModel favorite) async {
    try {
      if (favorite.service?.id == null) return;
      
      // Remove from favorites
      await apiClient.removeFromFavorites(favorite.service!.id!);
      
      // Remove from local list
      favorites.removeWhere((item) => item.id == favorite.id);
      
      Get.snackbar(
        'Success',
        'Removed from favorites',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: appTheme.whiteCustom,
      );
    } catch (e) {
      print('Error removing favorite: $e');
      Get.snackbar(
        'Error',
        'Failed to remove from favorites',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: appTheme.colorFF8080,
        colorText: appTheme.whiteCustom,
      );
    }
  }
  
  void onServiceTap(FavoriteItemModel favorite) {
    // Try to get service ID from multiple sources
    final serviceId = favorite.service?.id ?? favorite.serviceId;
    
    if (serviceId != null && serviceId.isNotEmpty) {
      Get.toNamed(
        AppRoutes.serviceDetailScreen,
        arguments: {'serviceId': serviceId},
      );
    } else {
      print('Error: No service ID found for favorite');
      print('Favorite ID: ${favorite.id}');
      print('Service ID from service: ${favorite.service?.id}');
      print('Service ID direct: ${favorite.serviceId}');
      Get.snackbar(
        'Error',
        'Service ID not found',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: appTheme.colorFF8080,
        colorText: appTheme.whiteCustom,
      );
    }
  }
  
  void onShowMoreTap() {
    loadFavorites();
  }
  
  Future<void> onRefresh() async {
    await loadFavorites(isRefresh: true);
  }
}