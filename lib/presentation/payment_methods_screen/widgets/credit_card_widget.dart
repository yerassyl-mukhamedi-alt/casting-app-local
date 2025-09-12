import 'package:flutter/material.dart';
import '../../../core/app_export.dart';

class CreditCardWidget extends StatelessWidget {
  final String cardNumber;
  final String cardHolder;
  final String expiryDate;
  final String cvv;
  final bool showCvv;
  final String? cardType;

  const CreditCardWidget({
    Key? key,
    required this.cardNumber,
    required this.cardHolder,
    required this.expiryDate,
    required this.cvv,
    this.showCvv = false,
    this.cardType,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200.h,
      margin: EdgeInsets.symmetric(horizontal: 20.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.h),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF1E1E1E),
            Color(0xFF3A3A3A),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 20,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Background pattern
          Positioned(
            right: -50,
            top: -50,
            child: Container(
              width: 200.h,
              height: 200.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    Colors.white.withOpacity(0.1),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            left: -30,
            bottom: -30,
            child: Container(
              width: 150.h,
              height: 150.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    Colors.white.withOpacity(0.05),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          // Card content
          Padding(
            padding: EdgeInsets.all(20.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Card type logo
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      width: 50.h,
                      height: 30.h,
                      decoration: BoxDecoration(
                        color: Colors.amber[700],
                        borderRadius: BorderRadius.circular(4.h),
                      ),
                      child: Center(
                        child: Text(
                          _getCardTypeLogo(),
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10.fSize,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    Icon(
                      Icons.contactless,
                      color: Colors.white.withOpacity(0.8),
                      size: 24.h,
                    ),
                  ],
                ),
                // Card number
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _formatCardNumber(cardNumber),
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20.fSize,
                        letterSpacing: 2,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    if (showCvv) ...[
                      SizedBox(height: 8.h),
                      Row(
                        children: [
                          Text(
                            'CVV: ',
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.7),
                              fontSize: 12.fSize,
                            ),
                          ),
                          Text(
                            cvv.isEmpty ? '***' : cvv,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 14.fSize,
                              letterSpacing: 1,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
                // Card holder and expiry
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'CARD HOLDER',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.5),
                            fontSize: 10.fSize,
                            letterSpacing: 1,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          cardHolder.isEmpty ? 'YOUR NAME' : cardHolder.toUpperCase(),
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14.fSize,
                            letterSpacing: 1,
                          ),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'EXPIRES',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.5),
                            fontSize: 10.fSize,
                            letterSpacing: 1,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          expiryDate.isEmpty ? 'MM/YY' : expiryDate,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14.fSize,
                            letterSpacing: 1,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _formatCardNumber(String number) {
    if (number.isEmpty) return '**** **** **** ****';
    
    // Remove spaces and format
    number = number.replaceAll(' ', '');
    String formatted = '';
    
    for (int i = 0; i < number.length; i++) {
      if (i > 0 && i % 4 == 0) {
        formatted += ' ';
      }
      formatted += number[i];
    }
    
    // Pad with asterisks if less than 16 digits
    while (formatted.replaceAll(' ', '').length < 16) {
      if (formatted.length > 0 && !formatted.endsWith(' ') && formatted.replaceAll(' ', '').length % 4 == 0) {
        formatted += ' ';
      }
      formatted += '*';
    }
    
    return formatted;
  }

  String _getCardTypeLogo() {
    if (cardNumber.startsWith('4')) return 'VISA';
    if (cardNumber.startsWith('5')) return 'MC';
    if (cardNumber.startsWith('3')) return 'AMEX';
    return 'CARD';
  }
}