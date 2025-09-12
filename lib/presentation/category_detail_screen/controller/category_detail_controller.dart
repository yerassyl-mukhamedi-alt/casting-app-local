import 'package:flutter/material.dart';
import '../../../core/app_export.dart';
import '../../../data/apiClient/api_client.dart';
import '../models/category_detail_model.dart';

class CategoryDetailController extends GetxController {
  final ApiClient apiClient = Get.find<ApiClient>();
  
  // Category data
  Rx<CategoryDetailModel?> categoryDetail = Rx<CategoryDetailModel?>(null);
  RxBool isLoading = false.obs;
  RxString error = ''.obs;
  
  // Category info from navigation
  String categoryId = '';
  String categoryName = '';
  
  @override
  void onInit() {
    super.onInit();
    
    // Get arguments from navigation
    final arguments = Get.arguments;
    if (arguments != null) {
      categoryId = arguments['categoryId'] ?? '';
      categoryName = arguments['categoryName'] ?? '';
    }
    
    if (categoryId.isNotEmpty) {
      fetchCategoryDetails();
    }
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
    // Navigate to services list for this service group
    Get.toNamed(AppRoutes.serviceListScreen, arguments: {
      'serviceGroupId': serviceGroup.id,
      'serviceGroupName': serviceGroup.name,
      'categoryId': categoryId,
      'subcategoryId': serviceGroup.subcategoryId,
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