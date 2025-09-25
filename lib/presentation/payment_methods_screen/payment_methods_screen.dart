import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../core/app_export.dart';
import '../../core/localization/localization_service.dart';
import '../../widgets/custom_image_view.dart';
import 'controller/payment_methods_controller.dart';
import 'widgets/credit_card_widget.dart';

class PaymentMethodsScreen extends GetWidget<PaymentMethodsController> {
  const PaymentMethodsScreen({Key? key}) : super(key: key);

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
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      SizedBox(height: 20.h),
                      // Card preview
                      Obx(() => CreditCardWidget(
                        cardNumber: controller.cardNumberController.text,
                        cardHolder: controller.cardHolderController.text,
                        expiryDate: controller.expiryDateController.text,
                        cvv: controller.cvvController.text,
                        showCvv: controller.showCvv.value,
                      )),
                      SizedBox(height: 30.h),
                      // Flip card button
                      GestureDetector(
                        onTap: () => controller.toggleCvvView(),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.rotate_left,
                              color: Colors.white.withOpacity(0.7),
                              size: 20.h,
                            ),
                            SizedBox(width: 8.h),
                            Obx(() => Text(
                              controller.showCvv.value ? tr('show_front') : tr('show_back'),
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.7),
                                fontSize: 14.fSize,
                              ),
                            )),
                          ],
                        ),
                      ),
                      SizedBox(height: 30.h),
                      // Form fields
                      _buildForm(),
                      SizedBox(height: 30.h),
                      // Existing cards
                      _buildExistingCards(),
                      SizedBox(height: 100.h),
                    ],
                  ),
                ),
              ),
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
            tr('payment_methods'),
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

  Widget _buildForm() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.h),
      child: Column(
        children: [
          _buildTextField(
            controller: controller.cardNumberController,
            label: tr('card_number'),
            hint: '1234 5678 9012 3456',
            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              _CardNumberFormatter(),
            ],
            maxLength: 19,
            onChanged: (value) => controller.update(),
          ),
          SizedBox(height: 20.h),
          _buildTextField(
            controller: controller.cardHolderController,
            label: tr('card_holder_name'),
            hint: 'JOHN DOE',
            textCapitalization: TextCapitalization.characters,
            onChanged: (value) => controller.update(),
          ),
          SizedBox(height: 20.h),
          Row(
            children: [
              Expanded(
                child: _buildTextField(
                  controller: controller.expiryDateController,
                  label: tr('expiry_date'),
                  hint: 'MM/YY',
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    _ExpiryDateFormatter(),
                  ],
                  maxLength: 5,
                  onChanged: (value) => controller.update(),
                ),
              ),
              SizedBox(width: 20.h),
              Expanded(
                child: _buildTextField(
                  controller: controller.cvvController,
                  label: tr('cvv'),
                  hint: '123',
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                  ],
                  maxLength: 4,
                  obscureText: true,
                  onChanged: (value) => controller.update(),
                ),
              ),
            ],
          ),
          SizedBox(height: 30.h),
          Obx(() => Container(
            width: double.infinity,
            height: 50.h,
            child: ElevatedButton(
              onPressed: controller.isLoading.value ? null : controller.addCard,
              style: ElevatedButton.styleFrom(
                backgroundColor: appTheme.colorFF8080,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.h),
                ),
              ),
              child: controller.isLoading.value
                  ? SizedBox(
                      height: 20.h,
                      width: 20.h,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                    )
                  : Text(
                      tr('add_card'),
                      style: TextStyle(
                        fontSize: 16.fSize,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
            ),
          )),
        ],
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    TextInputType? keyboardType,
    List<TextInputFormatter>? inputFormatters,
    int? maxLength,
    bool obscureText = false,
    TextCapitalization textCapitalization = TextCapitalization.none,
    Function(String)? onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withOpacity(0.7),
            fontSize: 14.fSize,
          ),
        ),
        SizedBox(height: 8.h),
        TextField(
          controller: controller,
          style: TextStyle(
            color: Colors.white,
            fontSize: 16.fSize,
          ),
          keyboardType: keyboardType,
          inputFormatters: inputFormatters,
          maxLength: maxLength,
          obscureText: obscureText,
          textCapitalization: textCapitalization,
          onChanged: onChanged,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(
              color: Colors.white.withOpacity(0.3),
              fontSize: 16.fSize,
            ),
            counterText: '',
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
      ],
    );
  }

  Widget _buildExistingCards() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Obx(() => Text(
            tr('your_cards'),
            style: TextStyle(
              color: Colors.white,
              fontSize: 18.fSize,
              fontWeight: FontWeight.w600,
            ),
          )),
          SizedBox(height: 16.h),
          Obx(() {
            if (controller.isLoadingCards.value) {
              return Center(
                child: CircularProgressIndicator(
                  color: appTheme.colorFF8080,
                ),
              );
            }
            
            if (controller.cards.isEmpty) {
              return Center(
                child: Text(
                  tr('no_cards_yet'),
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.5),
                    fontSize: 14.fSize,
                  ),
                ),
              );
            }
            
            return Column(
              children: controller.cards.map((card) => _buildCardItem(card)).toList(),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildCardItem(Map<String, dynamic> card) {
    final isDefault = card['isDefault'] == true;
    
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(16.h),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12.h),
        border: Border.all(
          color: isDefault ? appTheme.colorFF8080 : Colors.white.withOpacity(0.1),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 50.h,
            height: 30.h,
            decoration: BoxDecoration(
              color: _getCardColor(card['brand']),
              borderRadius: BorderRadius.circular(4.h),
            ),
            child: Center(
              child: Text(
                _getCardBrandText(card['brand']),
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 10.fSize,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          SizedBox(width: 16.h),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '**** **** **** ${card['last4']}',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16.fSize,
                    letterSpacing: 1,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  '${card['expiryMonth']}/${card['expiryYear'].toString().substring(2)}',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.5),
                    fontSize: 12.fSize,
                  ),
                ),
              ],
            ),
          ),
          if (isDefault)
            Container(
              padding: EdgeInsets.symmetric(horizontal: 8.h, vertical: 4.h),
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
          SizedBox(width: 8.h),
          GestureDetector(
            onTap: () => controller.deleteCard(card['id']),
            child: Icon(
              Icons.delete_outline,
              color: Colors.red.withOpacity(0.7),
              size: 20.h,
            ),
          ),
        ],
      ),
    );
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
}

class _CardNumberFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final text = newValue.text.replaceAll(' ', '');
    final buffer = StringBuffer();
    
    for (int i = 0; i < text.length; i++) {
      if (i > 0 && i % 4 == 0) {
        buffer.write(' ');
      }
      buffer.write(text[i]);
    }
    
    return TextEditingValue(
      text: buffer.toString(),
      selection: TextSelection.collapsed(offset: buffer.length),
    );
  }
}

class _ExpiryDateFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final text = newValue.text.replaceAll('/', '');
    final buffer = StringBuffer();
    
    for (int i = 0; i < text.length && i < 4; i++) {
      if (i == 2) {
        buffer.write('/');
      }
      buffer.write(text[i]);
    }
    
    return TextEditingValue(
      text: buffer.toString(),
      selection: TextSelection.collapsed(offset: buffer.length),
    );
  }
}