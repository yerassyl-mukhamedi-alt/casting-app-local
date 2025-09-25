import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/app_export.dart';
import '../../core/localization/localization_service.dart';
import 'controller/wallet_controller.dart';
import 'widgets/top_up_dialog.dart';

class WalletScreen extends GetWidget<WalletController> {
  const WalletScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appTheme.blackCustom,
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(ImageConstant.imgGroupGray90007891x391),
            fit: BoxFit.cover,
          
            opacity: 0.3,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(),
              _buildBalanceCard(),
              _buildTopUpButton(),
              _buildTransactionHistory(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: EdgeInsets.all(16.h),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Get.back(),
            child: Icon(
              Icons.arrow_back_ios,
              color: Colors.white,
              size: 24.h,
            ),
          ),
          SizedBox(width: 16.h),
          Obx(() => Text(
            tr('wallet'),
            style: TextStyle(
              color: Colors.white,
              fontSize: 20.fSize,
              fontWeight: FontWeight.w600,
            ),
          )),
        ],
      ),
    );
  }

  Widget _buildBalanceCard() {
    return Container(
      margin: EdgeInsets.all(20.h),
      padding: EdgeInsets.all(24.h),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            appTheme.colorFF8080,
            appTheme.colorFF8080.withOpacity(0.7),
          ],
        ),
        borderRadius: BorderRadius.circular(16.h),
        boxShadow: [
          BoxShadow(
            color: appTheme.colorFF8080.withOpacity(0.3),
            blurRadius: 20,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                tr('current_balance'),
                style: TextStyle(
                  color: Colors.white.withOpacity(0.9),
                  fontSize: 14.fSize,
                ),
              ),
              Icon(
                Icons.account_balance_wallet,
                color: Colors.white,
                size: 24.h,
              ),
            ],
          ),
          SizedBox(height: 16.h),
          Obx(() {
            if (controller.isLoadingBalance.value) {
              return SizedBox(
                height: 40.h,
                child: Center(
                  child: CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 2,
                  ),
                ),
              );
            }
            return Text(
              '${controller.formatBalance(controller.balance.value)} ${tr('currency')}',
              style: TextStyle(
                color: Colors.white,
                fontSize: 32.fSize,
                fontWeight: FontWeight.bold,
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildTopUpButton() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.h),
      child: Container(
        width: double.infinity,
        height: 50.h,
        child: ElevatedButton(
          onPressed: () => _showTopUpDialog(),
          style: ElevatedButton.styleFrom(
            backgroundColor: appTheme.greenCustom,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.h),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.add_circle_outline, size: 20.h),
              SizedBox(width: 8.h),
              Text(
                tr('top_up_wallet'),
                style: TextStyle(
                  fontSize: 16.fSize,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTransactionHistory() {
    return Expanded(
      child: Padding(
        padding: EdgeInsets.all(20.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Obx(() => Text(
              tr('transaction_history'),
              style: TextStyle(
                color: Colors.white,
                fontSize: 18.fSize,
                fontWeight: FontWeight.w600,
              ),
            )),
            SizedBox(height: 16.h),
            Expanded(
              child: Obx(() {
                if (controller.isLoadingTransactions.value) {
                  return Center(
                    child: CircularProgressIndicator(
                      color: appTheme.colorFF8080,
                    ),
                  );
                }
                
                if (controller.transactions.isEmpty) {
                  return Center(
                    child: Text(
                      tr('no_transactions'),
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.5),
                        fontSize: 14.fSize,
                      ),
                    ),
                  );
                }
                
                return ListView.builder(
                  itemCount: controller.transactions.length,
                  itemBuilder: (context, index) {
                    final transaction = controller.transactions[index];
                    return _buildTransactionItem(transaction);
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTransactionItem(Map<String, dynamic> transaction) {
    final isSpend = transaction['type'] == 'SPEND';
    final amount = transaction['amount'] ?? 0;
    
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(16.h),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12.h),
        border: Border.all(
          color: Colors.white.withOpacity(0.1),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 40.h,
            height: 40.h,
            decoration: BoxDecoration(
              color: isSpend 
                  ? Colors.red.withOpacity(0.2)
                  : Colors.green.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: Icon(
              isSpend ? Icons.arrow_upward : Icons.arrow_downward,
              color: isSpend ? Colors.red : Colors.green,
              size: 20.h,
            ),
          ),
          SizedBox(width: 16.h),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  transaction['description'] ?? _getTransactionTypeText(transaction['type']),
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14.fSize,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  controller.formatDate(transaction['createdAt']),
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.5),
                    fontSize: 12.fSize,
                  ),
                ),
              ],
            ),
          ),
          Text(
            '${isSpend ? '-' : '+'}${controller.formatBalance(amount)} ${tr('currency')}',
            style: TextStyle(
              color: isSpend ? Colors.red : Colors.green,
              fontSize: 16.fSize,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  String _getTransactionTypeText(String? type) {
    switch (type) {
      case 'TOP_UP':
        return tr('wallet_top_up');
      case 'SPEND':
        return tr('payment');
      case 'REFUND':
        return tr('refund');
      case 'BONUS':
        return tr('bonus');
      default:
        return tr('transaction');
    }
  }

  void _showTopUpDialog() {
    Get.dialog(
      TopUpDialog(
        onTopUp: (amount, paymentMethodId) {
          controller.topUpWallet(amount, paymentMethodId);
        },
      ),
      barrierDismissible: false,
    );
  }
}