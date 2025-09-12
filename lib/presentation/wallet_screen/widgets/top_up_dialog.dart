import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../../core/app_export.dart';
import '../../../core/localization/localization_service.dart';
import '../../../data/apiClient/api_client.dart';

class TopUpDialog extends StatefulWidget {
  final Function(int amount, String paymentMethodId) onTopUp;

  const TopUpDialog({
    Key? key,
    required this.onTopUp,
  }) : super(key: key);

  @override
  State<TopUpDialog> createState() => _TopUpDialogState();
}

class _TopUpDialogState extends State<TopUpDialog> {
  final ApiClient apiClient = Get.find<ApiClient>();
  final TextEditingController amountController = TextEditingController();
  
  List<int> quickAmounts = [10000, 25000, 50000, 100000, 250000, 500000];
  List<Map<String, dynamic>> paymentMethods = [];
  String? selectedPaymentMethodId;
  bool isLoadingMethods = true;
  bool isProcessing = false;

  @override
  void initState() {
    super.initState();
    _loadPaymentMethods();
  }

  Future<void> _loadPaymentMethods() async {
    try {
      final result = await apiClient.getPaymentMethods();
      if (result['success'] == true) {
        final data = result['data'];
        if (data['cards'] != null) {
          setState(() {
            paymentMethods = List<Map<String, dynamic>>.from(data['cards']);
            if (paymentMethods.isNotEmpty) {
              // Select default card or first card
              final defaultCard = paymentMethods.firstWhere(
                (card) => card['isDefault'] == true,
                orElse: () => paymentMethods.first,
              );
              selectedPaymentMethodId = defaultCard['id'];
            }
            isLoadingMethods = false;
          });
        }
      }
    } catch (e) {
      setState(() {
        isLoadingMethods = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: appTheme.gray800,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.h),
      ),
      child: Container(
        padding: EdgeInsets.all(24.h),
        constraints: BoxConstraints(
          maxWidth: 400.h,
          maxHeight: 600.h,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              tr('top_up_wallet'),
              style: TextStyle(
                color: Colors.white,
                fontSize: 20.fSize,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 24.h),
            
            // Quick amount buttons
            Text(
              tr('select_amount'),
              style: TextStyle(
                color: Colors.white.withOpacity(0.7),
                fontSize: 14.fSize,
              ),
            ),
            SizedBox(height: 12.h),
            Wrap(
              spacing: 8.h,
              runSpacing: 8.h,
              children: quickAmounts.map((amount) {
                return GestureDetector(
                  onTap: () {
                    amountController.text = amount.toString();
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.h,
                      vertical: 8.h,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8.h),
                      border: Border.all(
                        color: Colors.white.withOpacity(0.2),
                      ),
                    ),
                    child: Text(
                      '${_formatAmount(amount)} ${tr('currency')}',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14.fSize,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            
            SizedBox(height: 20.h),
            
            // Custom amount input
            Text(
              tr('or_enter_amount'),
              style: TextStyle(
                color: Colors.white.withOpacity(0.7),
                fontSize: 14.fSize,
              ),
            ),
            SizedBox(height: 8.h),
            TextField(
              controller: amountController,
              style: TextStyle(
                color: Colors.white,
                fontSize: 16.fSize,
              ),
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
              ],
              decoration: InputDecoration(
                hintText: '0',
                hintStyle: TextStyle(
                  color: Colors.white.withOpacity(0.3),
                  fontSize: 16.fSize,
                ),
                suffixText: tr('currency'),
                suffixStyle: TextStyle(
                  color: Colors.white.withOpacity(0.7),
                  fontSize: 16.fSize,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.h),
                  borderSide: BorderSide(
                    color: Colors.white.withOpacity(0.2),
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.h),
                  borderSide: BorderSide(
                    color: appTheme.colorFF8080,
                  ),
                ),
                filled: true,
                fillColor: Colors.white.withOpacity(0.05),
              ),
            ),
            
            SizedBox(height: 20.h),
            
            // Payment method selection
            Text(
              tr('payment_method'),
              style: TextStyle(
                color: Colors.white.withOpacity(0.7),
                fontSize: 14.fSize,
              ),
            ),
            SizedBox(height: 8.h),
            
            if (isLoadingMethods)
              Center(
                child: CircularProgressIndicator(
                  color: appTheme.colorFF8080,
                ),
              )
            else if (paymentMethods.isEmpty)
              GestureDetector(
                onTap: () {
                  Get.back();
                  Get.toNamed('/payment_methods_screen');
                },
                child: Container(
                  padding: EdgeInsets.all(16.h),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(8.h),
                    border: Border.all(
                      color: appTheme.colorFF8080.withOpacity(0.5),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.add_card,
                        color: appTheme.colorFF8080,
                        size: 20.h,
                      ),
                      SizedBox(width: 8.h),
                      Text(
                        tr('add_payment_method'),
                        style: TextStyle(
                          color: appTheme.colorFF8080,
                          fontSize: 14.fSize,
                        ),
                      ),
                    ],
                  ),
                ),
              )
            else
              ...paymentMethods.map((method) {
                final isSelected = selectedPaymentMethodId == method['id'];
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedPaymentMethodId = method['id'];
                    });
                  },
                  child: Container(
                    margin: EdgeInsets.only(bottom: 8.h),
                    padding: EdgeInsets.all(12.h),
                    decoration: BoxDecoration(
                      color: isSelected 
                          ? appTheme.colorFF8080.withOpacity(0.2)
                          : Colors.white.withOpacity(0.05),
                      borderRadius: BorderRadius.circular(8.h),
                      border: Border.all(
                        color: isSelected 
                            ? appTheme.colorFF8080
                            : Colors.white.withOpacity(0.1),
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 40.h,
                          height: 24.h,
                          decoration: BoxDecoration(
                            color: _getCardColor(method['brand']),
                            borderRadius: BorderRadius.circular(4.h),
                          ),
                          child: Center(
                            child: Text(
                              _getCardBrandText(method['brand']),
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 8.fSize,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 12.h),
                        Text(
                          '**** ${method['last4']}',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14.fSize,
                          ),
                        ),
                        Spacer(),
                        if (method['isDefault'] == true)
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 8.h,
                              vertical: 2.h,
                            ),
                            decoration: BoxDecoration(
                              color: appTheme.colorFF8080.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(4.h),
                            ),
                            child: Text(
                              tr('default'),
                              style: TextStyle(
                                color: appTheme.colorFF8080,
                                fontSize: 10.fSize,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            
            SizedBox(height: 24.h),
            
            // Action buttons
            Row(
              children: [
                Expanded(
                  child: TextButton(
                    onPressed: isProcessing ? null : () => Get.back(),
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 12.h),
                    ),
                    child: Text(
                      tr('cancel'),
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.7),
                        fontSize: 14.fSize,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 16.h),
                Expanded(
                  child: ElevatedButton(
                    onPressed: isProcessing ? null : _processTopUp,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: appTheme.colorFF8080,
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(vertical: 12.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.h),
                      ),
                    ),
                    child: isProcessing
                        ? SizedBox(
                            height: 20.h,
                            width: 20.h,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                            ),
                          )
                        : Text(
                            tr('top_up'),
                            style: TextStyle(
                              fontSize: 14.fSize,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _processTopUp() {
    final amount = int.tryParse(amountController.text) ?? 0;
    
    if (amount <= 0) {
      Get.snackbar(
        tr('error'),
        tr('enter_valid_amount'),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }
    
    if (selectedPaymentMethodId == null) {
      Get.snackbar(
        tr('error'),
        tr('select_payment_method'),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }
    
    setState(() {
      isProcessing = true;
    });
    
    widget.onTopUp(amount, selectedPaymentMethodId!);
  }

  String _formatAmount(int amount) {
    final str = amount.toString();
    final buffer = StringBuffer();
    
    for (int i = 0; i < str.length; i++) {
      if (i > 0 && (str.length - i) % 3 == 0) {
        buffer.write(' ');
      }
      buffer.write(str[i]);
    }
    
    return buffer.toString();
  }

  Color _getCardColor(String? brand) {
    switch (brand?.toLowerCase()) {
      case 'visa':
        return Colors.blue[700]!;
      case 'mastercard':
        return Colors.red[700]!;
      case 'amex':
        return Colors.green[700]!;
      default:
        return Colors.grey[700]!;
    }
  }

  String _getCardBrandText(String? brand) {
    switch (brand?.toLowerCase()) {
      case 'visa':
        return 'VISA';
      case 'mastercard':
        return 'MC';
      case 'amex':
        return 'AMEX';
      default:
        return 'CARD';
    }
  }

  @override
  void dispose() {
    amountController.dispose();
    super.dispose();
  }
}