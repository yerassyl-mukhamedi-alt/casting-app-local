import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/app_export.dart';
import '../../widgets/custom_image_view.dart';
import '../../widgets/custom_button.dart';
import '../../core/localization/localization_service.dart';
import 'controller/personal_info_controller.dart';

class PersonalInfoScreen extends GetWidget<PersonalInfoController> {
  const PersonalInfoScreen({Key? key}) : super(key: key);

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
              _buildTitle(),
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(horizontal: 24.h),
                  child: Column(
                    children: [
                      _buildProfilePhoto(),
                      SizedBox(height: 24.h),
                      _buildFormFields(),
                      SizedBox(height: 32.h),
                      _buildSaveButton(),
                      SizedBox(height: 32.h),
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
      padding: EdgeInsets.only(
        top: 16.h,
        left: 24.h,
        right: 24.h,
        bottom: 16.h,
      ),
      child: Row(
        children: [
          // Logo
          CustomImageView(
            imagePath: ImageConstant.img162x150,
            height: 57.h,
            width: 170.h,
            fit: BoxFit.contain,
          ),
          Spacer(),
          // Back button
          GestureDetector(
            onTap: () => Get.back(),
            child: Icon(
              Icons.arrow_back_ios,
              color: Colors.white,
              size: 24.h,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTitle() {
    return Container(
      padding: EdgeInsets.only(left: 24.h, right: 24.h, bottom: 24.h),
      alignment: Alignment.centerLeft,
      child: Obx(() => Text(
        tr('personal_info'),
        style: TextStyle(
          color: Colors.white,
          fontSize: 24.fSize,
          fontWeight: FontWeight.w600,
        ),
      )),
    );
  }

  Widget _buildProfilePhoto() {
    return Column(
      children: [
        Obx(() => Container(
          width: 120.h,
          height: 120.h,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: Colors.white.withOpacity(0.3),
              width: 2,
            ),
          ),
          child: ClipOval(
            child: controller.profileImagePath.value.isNotEmpty
                ? CustomImageView(
                    imagePath: controller.profileImagePath.value,
                    height: 120.h,
                    width: 120.h,
                    fit: BoxFit.cover,
                  )
                : CustomImageView(
                    imagePath: ImageConstant.imgMask,
                    height: 120.h,
                    width: 120.h,
                    fit: BoxFit.cover,
                  ),
          ),
        )),
        SizedBox(height: 12.h),
        GestureDetector(
          onTap: controller.pickProfileImage,
          child: Obx(() => Text(
            tr('profile_photo'),
            style: TextStyle(
              color: appTheme.colorFF8080,
              fontSize: 14.fSize,
              fontWeight: FontWeight.w500,
            ),
          )),
        ),
      ],
    );
  }

  Widget _buildFormFields() {
    return Column(
      children: [
        _buildTextField(
          label: tr('name'),
          controller: controller.nameController,
          hint: controller.nameController.text.isEmpty ? tr('enter_name') : null,
        ),
        SizedBox(height: 16.h),
        _buildTextField(
          label: tr('nickname'),
          controller: controller.nicknameController,
          hint: tr('enter_nickname'),
        ),
        SizedBox(height: 16.h),
        _buildTextField(
          label: tr('phone'),
          controller: controller.phoneController,
          keyboardType: TextInputType.phone,
          readOnly: true, // Phone is usually not editable after registration
        ),
        SizedBox(height: 16.h),
        _buildTextField(
          label: tr('email'),
          controller: controller.emailController,
          keyboardType: TextInputType.emailAddress,
        ),
        SizedBox(height: 16.h),
        _buildTextField(
          label: tr('country'),
          controller: controller.countryController,
        ),
        SizedBox(height: 16.h),
        _buildTextField(
          label: tr('city'),
          controller: controller.cityController,
        ),
      ],
    );
  }

  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    String? hint,
    TextInputType? keyboardType,
    bool readOnly = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withOpacity(0.7),
            fontSize: 14.fSize,
            fontWeight: FontWeight.w400,
          ),
        ),
        SizedBox(height: 8.h),
        Container(
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: Colors.white.withOpacity(0.3),
                width: 1,
              ),
            ),
          ),
          child: TextField(
            controller: controller,
            style: TextStyle(
              color: Colors.white,
              fontSize: 16.fSize,
            ),
            keyboardType: keyboardType,
            readOnly: readOnly,
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: TextStyle(
                color: Colors.white.withOpacity(0.3),
                fontSize: 16.fSize,
              ),
              border: InputBorder.none,
              isDense: true,
              contentPadding: EdgeInsets.only(bottom: 8.h),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSaveButton() {
    return Center(
      child: Obx(() => Container(
        width: double.infinity,
        height: 50.h,
        child: ElevatedButton(
          onPressed: controller.isLoading.value ? null : controller.saveProfile,
          style: ElevatedButton.styleFrom(
            backgroundColor: appTheme.colorFF8080,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.h),
            ),
            elevation: 0,
          ),
          child: Text(
            tr('save'),
            style: TextStyle(
              fontSize: 16.fSize,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      )),
    );
  }
}