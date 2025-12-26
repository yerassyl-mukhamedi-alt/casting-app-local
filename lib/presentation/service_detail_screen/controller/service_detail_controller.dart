import 'dart:convert';
import 'package:flutter/material.dart';

import '../../../core/app_export.dart';
import '../../../data/apiClient/api_client.dart';
import '../../messages_screen/controller/messages_controller.dart';

class ServiceDetailController extends GetxController {
  final ApiClient _apiClient = ApiClient();
  
  // Store current user info for reviews
  String currentUserName = '';
  String currentUserId = '';
  
  RxMap<String, dynamic> serviceDetail = <String, dynamic>{}.obs;
  RxBool isLoading = false.obs;
  RxString errorMessage = ''.obs;
  RxInt currentImageIndex = 0.obs;
  RxBool isDescriptionExpanded = false.obs;
  RxList<Map<String, dynamic>> reviews = <Map<String, dynamic>>[].obs;
  RxBool showReviewForm = false.obs;
  RxBool isSubmittingReview = false.obs;
  RxInt selectedRating = 0.obs;
  TextEditingController reviewCommentController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    // Try to get current user info from storage or previous screens
    _loadCurrentUserInfo();
    
    // Check if this is a random service
    final args = Get.arguments;
    if (args != null && args['fromRandomServices'] == true && args['serviceData'] != null) {
      // Load random service data directly
      _loadRandomServiceData(args['serviceData']);
    } else {
      // Get service ID from route parameters or arguments
      String? serviceId = Get.parameters['id'];
      
      // If not in parameters, check arguments (used by favorites and other screens)
      if ((serviceId == null || serviceId.isEmpty) && args != null) {
        serviceId = args['serviceId']?.toString();
      }
      
      if (serviceId != null && serviceId.isNotEmpty) {
        fetchServiceDetail(serviceId);
      } else {
        errorMessage.value = 'Service ID not provided';
        print('❌ [ServiceDetail] No service ID provided');
        print('❌ [ServiceDetail] Parameters: ${Get.parameters}');
        print('❌ [ServiceDetail] Arguments: ${Get.arguments}');
      }
    }
  }
  
  void _loadCurrentUserInfo() {
    // Try to get user info from arguments or storage
    // This is a temporary solution - ideally this should come from a global auth state
    final args = Get.arguments;
    if (args != null && args['currentUser'] != null) {
      currentUserName = args['currentUser']['fullName'] ?? '';
      currentUserId = args['currentUser']['id'] ?? '';
    }
  }

  Future<void> fetchServiceDetail(String serviceId) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      
      print('🔍 [ServiceDetail] Fetching service ID: $serviceId');
      
      final result = await _apiClient.getServiceById(serviceId);
      print('📊 [ServiceDetail] API Response: $result');
      
      if (result['success'] == true) {
        serviceDetail.value = result['data'];
        print('✅ [ServiceDetail] Service loaded: ${serviceDetail['title']}');
        // Load reviews for the service
        fetchReviews();
      } else {
        errorMessage.value = result['error'] ?? 'Failed to load service details';
        print('❌ [ServiceDetail] Error: ${errorMessage.value}');
      }
    } catch (e) {
      errorMessage.value = 'Error loading service: ${e.toString()}';
      print('❌ [ServiceDetail] Exception: $e');
    } finally {
      isLoading.value = false;
    }
  }

  void onBackPressed() {
    Get.back();
  }

  void onContactPressed() async {
    try {
      final serviceOwnerUserId = serviceDetail['user']?['id']?.toString() ?? 
                                serviceDetail['userId']?.toString() ?? '';
      final serviceTitle = serviceDetail['title'] ?? 'Unknown Service';
      
      if (serviceOwnerUserId.isEmpty) {
        Get.snackbar(
          'Ошибка',
          'Не удается определить владельца услуги',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        return;
      }
      
      print('🔄 [ServiceDetail] Starting chat with service owner: $serviceOwnerUserId for service: $serviceTitle');
      
      // Get or create MessagesController instance
      MessagesController messagesController;
      if (Get.isRegistered<MessagesController>()) {
        messagesController = Get.find<MessagesController>();
      } else {
        messagesController = Get.put(MessagesController());
      }
      
      // Start chat with the service owner
      final chatId = await messagesController.startChatWithUser(serviceOwnerUserId);
      
      if (chatId != null) {
        // Navigate directly to chat detail screen
        Get.toNamed('/chat_detail_screen', arguments: {
          'chatId': chatId,
          'otherUserId': serviceOwnerUserId,
          'otherUserName': userName,
          'avatarUrl': serviceDetail['user']?['avatarUrl'] ?? ImageConstant.imgMask,
        });
        print('✅ [ServiceDetail] Successfully started chat: $chatId, navigating to chat detail');
      }
    } catch (e) {
      print('❌ [ServiceDetail] Error starting chat: $e');
      Get.snackbar(
        'Ошибка',
        'Произошла ошибка при создании чата',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  void onFavoriteToggle() async {
    // Toggle favorite state optimistically
    final previousState = serviceDetail['isFavorite'] ?? false;
    serviceDetail['isFavorite'] = !previousState;
    serviceDetail.refresh(); // Force UI update
    
    try {
      final serviceId = serviceDetail['id']?.toString() ?? '';
      
      if (serviceDetail['isFavorite'] == true) {
        // Add to favorites
        print('🔍 [ServiceDetail] Adding to favorites: $serviceId');
        final response = await _apiClient.addToFavorites(serviceId);
        
        if (response['success'] != true) {
          // Revert on failure
          serviceDetail['isFavorite'] = previousState;
          serviceDetail.refresh();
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
            backgroundColor: Colors.green,
            colorText: Colors.white,
            duration: Duration(seconds: 1),
          );
        }
      } else {
        // Remove from favorites
        print('🔍 [ServiceDetail] Removing from favorites: $serviceId');
        final response = await _apiClient.removeFromFavorites(serviceId);
        
        if (response['success'] != true) {
          // Revert on failure
          serviceDetail['isFavorite'] = previousState;
          serviceDetail.refresh();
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
            backgroundColor: Colors.green,
            colorText: Colors.white,
            duration: Duration(seconds: 1),
          );
        }
      }
    } catch (e) {
      // Revert on error
      serviceDetail['isFavorite'] = previousState;
      serviceDetail.refresh();
      print('❌ [ServiceDetail] Favorite error: $e');
      Get.snackbar(
        'Ошибка',
        'Произошла ошибка при обновлении избранного',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  void onImageIndexChanged(int index) {
    currentImageIndex.value = index;
  }

  void toggleDescriptionExpanded() {
    isDescriptionExpanded.value = !isDescriptionExpanded.value;
    print('🔄 [ServiceDetail] Description expanded: ${isDescriptionExpanded.value}');
  }
  
  void _loadRandomServiceData(Map<String, dynamic> serviceData) {
    print('📦 [ServiceDetail] Loading random service data');
    
    // Transform the service data to match the expected format
    serviceDetail.value = {
      'id': serviceData['id'],
      'title': serviceData['title'],
      'description': serviceData['description'],
      'category': serviceData['category'],
      'price': int.tryParse(serviceData['price'].toString()) ?? 0, // Safe conversion to int
      'rating': serviceData['rating'],
      'reviewsCount': serviceData['reviewsCount'],
      'location': serviceData['location'],
      'isAvailable': serviceData['isAvailable'] ?? true,
      'images': [serviceData['imageUrl']], // Wrap single image in array
      'author': serviceData['title'].split(' - ')[0], // Extract name from title
      'isFavorite': false,
      'createdAt': DateTime.now().toIso8601String(),
      'updatedAt': DateTime.now().toIso8601String(),
    };
    
    // Add some mock reviews for random services
    reviews.value = [
      {
        'id': '1',
        'rating': 5.0,
        'comment': 'Отличный специалист! Рекомендую всем.',
        'author': {'fullName': 'Иван Петров'},
        'createdAt': DateTime.now().subtract(Duration(days: 5)).toIso8601String(),
      },
      {
        'id': '2',
        'rating': 4.0,
        'comment': 'Хорошая работа, профессиональный подход.',
        'author': {'fullName': 'Мария Сидорова'},
        'createdAt': DateTime.now().subtract(Duration(days: 10)).toIso8601String(),
      }
    ];
    
    isLoading.value = false;
    errorMessage.value = '';
    print('✅ [ServiceDetail] Random service data loaded successfully');
  }

  void onLeaveReviewPressed() {
    showReviewForm.value = true;
    selectedRating.value = 0;
    reviewCommentController.clear();
    print('Opening review form for service: ${serviceDetail['title']}');
  }

  void closeReviewForm() {
    showReviewForm.value = false;
    selectedRating.value = 0;
    reviewCommentController.clear();
  }

  void setRating(int rating) {
    selectedRating.value = rating;
  }

  Future<void> submitReview() async {
    if (selectedRating.value == 0) {
      Get.snackbar(
        'Ошибка',
        'Пожалуйста, выберите рейтинг',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    try {
      isSubmittingReview.value = true;
      
      final serviceId = serviceDetail['id']?.toString() ?? '';
      final result = await _apiClient.addReview(
        serviceId: serviceId,
        rating: selectedRating.value,
        comment: reviewCommentController.text.trim().isNotEmpty 
            ? reviewCommentController.text.trim() 
            : null,
      );

      if (result['success'] == true) {
        Get.snackbar(
          'Успешно',
          'Ваш отзыв добавлен',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
        
        // If the API returns the new review, add it to the list immediately
        if (result['data'] != null) {
          final newReview = result['data'];
          final formattedReview = {
            'id': newReview['id'],
            'userName': newReview['user']?['fullName'] ?? 
                       newReview['user']?['name'] ?? 
                       currentUserName.isNotEmpty ? currentUserName : 'Вы',
            'rating': newReview['rating'] ?? selectedRating.value,
            'date': newReview['createdAt'] ?? DateTime.now().toIso8601String(),
            'comment': newReview['comment'] ?? reviewCommentController.text.trim(),
            'userId': newReview['userId'] ?? currentUserId,
          };
          
          // Add the new review to the beginning of the list
          reviews.insert(0, formattedReview);
        }
        
        // Close form and refresh reviews
        closeReviewForm();
        // Still fetch reviews to ensure we have the latest data
        fetchReviews();
      } else {
        Get.snackbar(
          'Ошибка',
          result['error'] ?? 'Не удалось добавить отзыв',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      print('❌ [ServiceDetail] Submit review error: $e');
      Get.snackbar(
        'Ошибка',
        'Произошла ошибка при отправке отзыва',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isSubmittingReview.value = false;
    }
  }

  Future<void> fetchReviews() async {
    try {
      final serviceId = serviceDetail['id']?.toString() ?? '';
      if (serviceId.isEmpty) return;

      print('🔍 [ServiceDetail] Fetching reviews for service: $serviceId');
      
      final result = await _apiClient.getReviewsForService(serviceId);
      
      if (result['success'] == true) {
        final reviewsData = result['data'] as List? ?? [];
        print('📊 [ServiceDetail] Raw reviews data: $reviewsData');
        
        reviews.value = reviewsData.map((review) {
          print('📊 [ServiceDetail] Processing review: $review');
          print('📊 [ServiceDetail] User data: ${review['user']}');
          
          // Try different paths to get the user name
          String userName = 'Anonymous';
          if (review['user'] != null) {
            userName = review['user']['fullName'] ?? 
                      review['user']['name'] ?? 
                      review['user']['email']?.split('@')[0] ?? 
                      'Anonymous';
          }
          
          return {
            'id': review['id'],
            'userName': userName,
            'rating': review['rating'] ?? 0,
            'date': review['createdAt'] ?? '',
            'comment': review['comment'] ?? '',
            'userId': review['userId'] ?? '',
          };
        }).toList();
        
        print('✅ [ServiceDetail] Loaded ${reviews.length} reviews');
      } else {
        print('❌ [ServiceDetail] Failed to load reviews: ${result['error']}');
        reviews.value = [];
      }
    } catch (e) {
      print('❌ [ServiceDetail] Exception loading reviews: $e');
      reviews.value = [];
    }
  }

  @override
  void onClose() {
    reviewCommentController.dispose();
    super.onClose();
  }

  // Helper methods for accessing nested data
  String get userName => serviceDetail['user']?['fullName'] ?? 'Unknown User';
  String get userPhone => serviceDetail['user']?['phone'] ?? '';
  String get userEmail => serviceDetail['user']?['email'] ?? '';
  
  String get cityName {
    final translations = serviceDetail['city']?['translations'] as List? ?? [];
    for (var translation in translations) {
      if (translation['language'] == 'ru') {
        return translation['name'] ?? '';
      }
    }
    return serviceDetail['city']?['name'] ?? '';
  }
  
  String get categoryName {
    final translations = serviceDetail['category']?['CategoryTranslation'] as List? ?? [];
    for (var translation in translations) {
      if (translation['language'] == 'ru') {
        return translation['name'] ?? '';
      }
    }
    return serviceDetail['category']?['name'] ?? '';
  }
  
  String get subcategoryName {
    final translations = serviceDetail['subcategory']?['SubcategoryTranslation'] as List? ?? [];
    for (var translation in translations) {
      if (translation['language'] == 'ru') {
        return translation['name'] ?? '';
      }
    }
    return serviceDetail['subcategory']?['name'] ?? '';
  }
  
  List<String> get serviceImages {
    try {
      final images = serviceDetail['images'];
      if (images == null) return [];
      if (images is List) {
        return images.map((img) => img.toString()).toList();
      } else {
        // If it's not a list, wrap it in a list
        return [images.toString()];
      }
    } catch (e) {
      print('❌ [ServiceDetail] Error getting service images: $e');
      return [];
    }
  }
  
  String get formattedPrice {
    final price = serviceDetail['price'] ?? 0;
    final numericPrice = price is String ? (int.tryParse(price) ?? 0) : price;
    return 'от $numericPrice тенге';
  }
  
  String get serviceAddress => serviceDetail['address'] ?? '';
  
  bool get isVerified => serviceDetail['verified'] ?? false;
  bool get isFavorite => serviceDetail['isFavorite'] ?? false;
  
  int get promotionLevel => serviceDetail['promotionLevel'] ?? 0;
  int get liftsRemaining => serviceDetail['liftsRemaining'] ?? 0;
  
  String get formattedExpiryDate {
    final expiresAt = serviceDetail['expiresAt'];
    if (expiresAt == null) return '';
    
    try {
      final date = DateTime.parse(expiresAt);
      return 'Действительно до: ${date.day}.${date.month}.${date.year}';
    } catch (e) {
      return '';
    }
  }
}