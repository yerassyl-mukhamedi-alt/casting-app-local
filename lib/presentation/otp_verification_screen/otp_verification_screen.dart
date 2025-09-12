import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'controller/otp_verification_controller.dart';
import '../../core/app_export.dart';

class OtpVerificationScreen extends GetWidget<OtpVerificationController> {
  const OtpVerificationScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        body: Container(
          width: double.maxFinite,
          padding: EdgeInsets.symmetric(horizontal: 20.h),
          child: Column(
            children: [
              SizedBox(height: 44.v),
              _buildHeader(),
              SizedBox(height: 50.v),
              _buildOtpInput(),
              SizedBox(height: 40.v),
              _buildConfirmOtpInput(),
              SizedBox(height: 50.v),
              _buildVerifyButton(),
              SizedBox(height: 24.v),
              _buildResendLink(),
              Spacer(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      children: [
        Text(
          "Verify Your Phone",
          style: TextStyleHelper.instance.headline24Bold.copyWith(
            color: appTheme.blackCustom,
          ),
        ),
        SizedBox(height: 12.v),
        Obx(() => Text(
          "Enter the verification code sent to\n${controller.phoneNumber.value}",
          textAlign: TextAlign.center,
          style: TextStyleHelper.instance.body14.copyWith(
            color: appTheme.blackCustom.withOpacity(0.7),
          ),
        )),
      ],
    );
  }

  Widget _buildOtpInput() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Enter OTP Code",
          style: theme.textTheme.titleMedium,
        ),
        SizedBox(height: 16.v),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: List.generate(
            4,
            (index) => _buildOtpField(index, controller.otpControllers),
          ),
        ),
      ],
    );
  }

  Widget _buildConfirmOtpInput() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Confirm OTP Code",
          style: theme.textTheme.titleMedium,
        ),
        SizedBox(height: 16.v),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: List.generate(
            4,
            (index) => _buildOtpField(index, controller.confirmOtpControllers),
          ),
        ),
      ],
    );
  }

  Widget _buildOtpField(int index, List<TextEditingController> controllers) {
    return Container(
      width: 60.h,
      height: 60.v,
      decoration: BoxDecoration(
        color: appTheme.whiteCustom,
        borderRadius: BorderRadius.circular(12.h),
        border: Border.all(
          color: appTheme.gray300,
          width: 1.h,
        ),
      ),
      child: TextField(
        controller: controllers[index],
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        maxLength: 1,
        style: TextStyleHelper.instance.headline24Bold,
        inputFormatters: [
          FilteringTextInputFormatter.digitsOnly,
        ],
        decoration: InputDecoration(
          counterText: '',
          border: InputBorder.none,
        ),
        onChanged: (value) {
          if (value.isNotEmpty && index < 3) {
            FocusScope.of(Get.context!).nextFocus();
          }
          controller.checkIfCanVerify();
        },
      ),
    );
  }

  Widget _buildVerifyButton() {
    return Center(
      child: Obx(() => GestureDetector(
            onTap: controller.canVerify.value && !controller.isVerifying.value
                ? () => controller.handleVerification()
                : null,
            child: Opacity(
              opacity: controller.canVerify.value && !controller.isVerifying.value ? 1.0 : 0.5,
              child: Container(
                width: 263.h,
                height: 48.h,
                decoration: BoxDecoration(
                  color: appTheme.colorFFF68D,
                  borderRadius: BorderRadius.circular(24.h),
                ),
                child: Center(
                  child: Text(
                    controller.isVerifying.value ? 'Verifying...' : 'Verify',
                    style: TextStyleHelper.instance.body14Bold2.copyWith(
                        color: appTheme.whiteCustom, height: 1.29),
                  ),
                ),
              ),
            ),
          )),
    );
  }

  Widget _buildResendLink() {
    return Obx(() {
      if (controller.canResend.value) {
        return TextButton(
          onPressed: controller.handleResendOtp,
          child: Text(
            "Resend Code",
            style: TextStyleHelper.instance.body14Bold2.copyWith(
              color: appTheme.colorFFF68D,
              decoration: TextDecoration.underline,
            ),
          ),
        );
      } else {
        return Text(
          "Resend code in ${controller.resendCountdown.value}s",
          style: TextStyleHelper.instance.body14.copyWith(
            color: appTheme.blackCustom.withOpacity(0.5),
          ),
        );
      }
    });
  }
}