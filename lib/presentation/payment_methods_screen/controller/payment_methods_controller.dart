import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/apiClient/api_client.dart';
import '../../../core/app_export.dart';

class PaymentMethodsController extends GetxController {
  final ApiClient apiClient = Get.find<ApiClient>();
  
  // Form controllers
  final cardNumberController = TextEditingController();
  final cardHolderController = TextEditingController();
  final expiryDateController = TextEditingController();
  final cvvController = TextEditingController();
  
  // Reactive variables
  RxBool showCvv = false.obs;
  RxBool isLoading = false.obs;
  RxBool isLoadingCards = false.obs;
  RxList<Map<String, dynamic>> cards = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadPaymentMethods();
  }

  @override
  void onClose() {
    cardNumberController.dispose();
    cardHolderController.dispose();
    expiryDateController.dispose();
    cvvController.dispose();
    super.onClose();
  }

  void toggleCvvView() {
    showCvv.value = !showCvv.value;
  }

  Future<void> loadPaymentMethods() async {
    try {
      isLoadingCards.value = true;
      final result = await apiClient.getPaymentMethods();
      
      if (result['success'] == true) {
        final data = result['data'];
        if (data['cards'] != null) {
          cards.value = List<Map<String, dynamic>>.from(data['cards']);
        }
      }
    } catch (e) {
      print('Error loading payment methods: $e');
    } finally {
      isLoadingCards.value = false;
    }
  }

  Future<void> addCard() async {
    if (!_validateForm()) return;
    
    isLoading.value = true;
    try {
      final result = await apiClient.addPaymentMethod(
        cardNumberController.text.replaceAll(' ', ''),
        cardHolderController.text.trim(),
        expiryDateController.text.trim(),
        cvvController.text.trim(),
      );
      
      if (result['success'] == true) {
        Get.snackbar(
          'Успешно',
          result['data']?['message'] ?? 'Карта добавлена',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: appTheme.greenCustom,
          colorText: Colors.white,
        );
        
        // Clear form
        cardNumberController.clear();
        cardHolderController.clear();
        expiryDateController.clear();
        cvvController.clear();
        
        // Reload cards
        await loadPaymentMethods();
      } else {
        Get.snackbar(
          'Ошибка',
          result['error'] ?? 'Не удалось добавить карту',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Ошибка',
        'Произошла ошибка при добавлении карты',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> deleteCard(String cardId) async {
    final confirm = await Get.dialog<bool>(
      AlertDialog(
        backgroundColor: appTheme.gray800,
        title: Text(
          'Удалить карту?',
          style: TextStyle(color: Colors.white),
        ),
        content: Text(
          'Вы уверены, что хотите удалить эту карту?',
          style: TextStyle(color: Colors.white.withOpacity(0.7)),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(result: false),
            child: Text(
              'Отмена',
              style: TextStyle(color: Colors.white.withOpacity(0.7)),
            ),
          ),
          TextButton(
            onPressed: () => Get.back(result: true),
            child: Text(
              'Удалить',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
    
    if (confirm != true) return;
    
    try {
      final result = await apiClient.deletePaymentMethod(cardId);
      
      if (result['success'] == true) {
        Get.snackbar(
          'Успешно',
          result['message'] ?? 'Карта удалена',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: appTheme.greenCustom,
          colorText: Colors.white,
        );
        
        // Reload cards
        await loadPaymentMethods();
      } else {
        Get.snackbar(
          'Ошибка',
          result['error'] ?? 'Не удалось удалить карту',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Ошибка',
        'Произошла ошибка при удалении карты',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  bool _validateForm() {
    if (cardNumberController.text.replaceAll(' ', '').length < 16) {
      Get.snackbar(
        'Ошибка',
        'Введите корректный номер карты',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return false;
    }
    
    if (cardHolderController.text.trim().isEmpty) {
      Get.snackbar(
        'Ошибка',
        'Введите имя держателя карты',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return false;
    }
    
    if (expiryDateController.text.length < 5) {
      Get.snackbar(
        'Ошибка',
        'Введите срок действия карты',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return false;
    }
    
    if (cvvController.text.length < 3) {
      Get.snackbar(
        'Ошибка',
        'Введите CVV код',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return false;
    }
    
    return true;
  }
}