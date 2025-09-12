import 'dart:async';
import 'package:flutter/material.dart';
import '../../../core/app_export.dart';
import '../../../data/apiClient/api_client.dart';

class OtpVerificationController extends GetxController {
  final List<TextEditingController> otpControllers = [];
  final List<TextEditingController> confirmOtpControllers = [];
  
  final phoneNumber = ''.obs;
  final canVerify = false.obs;
  final isVerifying = false.obs;
  final canResend = false.obs;
  final resendCountdown = 30.obs;
  
  Timer? _resendTimer;
  final apiClient = ApiClient();

  @override
  void onInit() {
    super.onInit();
    
    // Initialize OTP controllers
    for (int i = 0; i < 4; i++) {
      otpControllers.add(TextEditingController());
      confirmOtpControllers.add(TextEditingController());
    }
    
    // Get phone number from arguments
    final args = Get.arguments;
    if (args != null && args['phone'] != null) {
      phoneNumber.value = args['phone'];
    }
    
    // Send OTP automatically when page loads
    _sendInitialOtp();
    
    // Start resend countdown
    startResendCountdown();
  }

  void _sendInitialOtp() async {
    if (phoneNumber.value.isNotEmpty) {
      print('🔄 [OTP] Sending initial OTP to: ${phoneNumber.value}');
      try {
        final result = await apiClient.sendOtp(phoneNumber.value);
        if (result['success']) {
          print('✅ [OTP] Initial OTP sent successfully');
        } else {
          print('❌ [OTP] Failed to send initial OTP: ${result['error']}');
        }
      } catch (e) {
        print('❌ [OTP] Error sending initial OTP: ${e.toString()}');
      }
    }
  }

  @override
  void onClose() {
    _resendTimer?.cancel();
    for (var controller in otpControllers) {
      controller.dispose();
    }
    for (var controller in confirmOtpControllers) {
      controller.dispose();
    }
    super.onClose();
  }

  void checkIfCanVerify() {
    String otp = otpControllers.map((c) => c.text).join();
    String confirmOtp = confirmOtpControllers.map((c) => c.text).join();
    
    canVerify.value = otp.length == 4 && confirmOtp.length == 4;
  }

  void handleVerification() async {
    if (!canVerify.value) return;

    String otp = otpControllers.map((c) => c.text).join();
    String confirmOtp = confirmOtpControllers.map((c) => c.text).join();

    if (otp != confirmOtp) {
      Get.snackbar(
        'Error',
        'OTP codes do not match',
        backgroundColor: appTheme.redCustom,
        colorText: appTheme.whiteCustom,
      );
      return;
    }

    isVerifying.value = true;

    try {
      print('🔄 [OTP] Verifying OTP: $otp for phone: ${phoneNumber.value}');
      
      // Call the actual verification API
      final result = await apiClient.verifyOtp(
        phone: phoneNumber.value,
        otp: otp,
      );

      print('✅ [OTP] Verification result: $result');

      if (result['success']) {
        Get.snackbar(
          'Success',
          'Phone verified successfully!',
          backgroundColor: appTheme.colorFFF68D,
          colorText: appTheme.whiteCustom,
        );

        // Navigate to login screen
        Get.offAllNamed(AppRoutes.loginScreen);
      } else {
        Get.snackbar(
          'Error',
          result['error'] ?? 'Invalid OTP',
          backgroundColor: appTheme.redCustom,
          colorText: appTheme.whiteCustom,
        );
      }
    } catch (e) {
      print('❌ [OTP] Verification error: ${e.toString()}');
      Get.snackbar(
        'Error',
        'Verification failed: ${e.toString()}',
        backgroundColor: appTheme.redCustom,
        colorText: appTheme.whiteCustom,
      );
    } finally {
      isVerifying.value = false;
    }
  }

  void handleResendOtp() async {
    if (!canResend.value) return;

    try {
      final result = await apiClient.sendOtp(phoneNumber.value);
      
      if (result['success']) {
        Get.snackbar(
          'Success',
          'OTP sent successfully!',
          backgroundColor: appTheme.colorFFF68D,
          colorText: appTheme.whiteCustom,
        );
        
        // Reset countdown
        canResend.value = false;
        resendCountdown.value = 30;
        startResendCountdown();
        
        // Clear OTP fields
        for (var controller in otpControllers) {
          controller.clear();
        }
        for (var controller in confirmOtpControllers) {
          controller.clear();
        }
      } else {
        Get.snackbar(
          'Error',
          result['error'] ?? 'Failed to send OTP',
          backgroundColor: appTheme.redCustom,
          colorText: appTheme.whiteCustom,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Network error occurred',
        backgroundColor: appTheme.redCustom,
        colorText: appTheme.whiteCustom,
      );
    }
  }

  void startResendCountdown() {
    _resendTimer?.cancel();
    _resendTimer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (resendCountdown.value > 0) {
        resendCountdown.value--;
      } else {
        canResend.value = true;
        timer.cancel();
      }
    });
  }
}