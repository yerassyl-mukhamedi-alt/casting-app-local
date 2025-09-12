import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../../data/apiClient/api_client.dart';
import '../../../core/app_export.dart';

class WalletController extends GetxController {
  final ApiClient apiClient = Get.find<ApiClient>();
  
  // Reactive variables
  RxInt balance = 0.obs;
  RxBool isLoadingBalance = false.obs;
  RxBool isLoadingTransactions = false.obs;
  RxList<Map<String, dynamic>> transactions = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadWalletData();
  }

  Future<void> loadWalletData() async {
    await Future.wait([
      loadBalance(),
      loadTransactions(),
    ]);
  }

  Future<void> loadBalance() async {
    try {
      isLoadingBalance.value = true;
      final result = await apiClient.getWallet();
      
      if (result['success'] == true) {
        final data = result['data'];
        balance.value = data['balance'] ?? 0;
      }
    } catch (e) {
      print('Error loading wallet balance: $e');
    } finally {
      isLoadingBalance.value = false;
    }
  }

  Future<void> loadTransactions() async {
    try {
      isLoadingTransactions.value = true;
      final result = await apiClient.getTransactionHistory();
      
      if (result['success'] == true) {
        transactions.value = List<Map<String, dynamic>>.from(result['data'] ?? []);
      }
    } catch (e) {
      print('Error loading transactions: $e');
    } finally {
      isLoadingTransactions.value = false;
    }
  }

  Future<void> topUpWallet(int amount, String paymentMethodId) async {
    try {
      final result = await apiClient.topUpWallet(amount, paymentMethodId);
      
      if (result['success'] == true) {
        Get.back(); // Close dialog
        
        Get.snackbar(
          'Успешно',
          result['data']?['message'] ?? 'Кошелек пополнен',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: appTheme.greenCustom,
          colorText: Colors.white,
        );
        
        // Update balance
        if (result['data']?['newBalance'] != null) {
          balance.value = result['data']['newBalance'];
        }
        
        // Reload data
        await loadWalletData();
      } else {
        Get.back(); // Close dialog
        
        Get.snackbar(
          'Ошибка',
          result['error'] ?? 'Не удалось пополнить кошелек',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.back(); // Close dialog
      
      Get.snackbar(
        'Ошибка',
        'Произошла ошибка при пополнении',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  String formatBalance(int amount) {
    final formatter = NumberFormat('#,###', 'en_US');
    return formatter.format(amount).replaceAll(',', ' ');
  }

  String formatDate(String? dateString) {
    if (dateString == null) return '';
    
    try {
      final date = DateTime.parse(dateString);
      final now = DateTime.now();
      final difference = now.difference(date);
      
      if (difference.inDays == 0) {
        if (difference.inHours == 0) {
          if (difference.inMinutes == 0) {
            return 'Только что';
          }
          return '${difference.inMinutes} мин назад';
        }
        return '${difference.inHours} ч назад';
      } else if (difference.inDays == 1) {
        return 'Вчера';
      } else if (difference.inDays < 7) {
        return '${difference.inDays} дн назад';
      } else {
        final formatter = DateFormat('dd.MM.yyyy');
        return formatter.format(date);
      }
    } catch (e) {
      return '';
    }
  }
}