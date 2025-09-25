import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/app_export.dart';
import '../../widgets/common_bottom_navigation.dart';
import '../../widgets/custom_image_view.dart';
import '../../core/localization/localization_service.dart';
import 'controller/profile_controller.dart';

class ProfileScreen extends GetWidget<ProfileController> {
  const ProfileScreen({Key? key}) : super(key: key);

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
        child: Column(
          children: [
            _buildHeader(),
            _buildProfileTitle(),
            _buildMenuItems(),
            Spacer(),
          ],
        ),
      ),
      bottomNavigationBar: CommonBottomNavigation.buildBottomNavigation(
        selectedIndex: 4,
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: EdgeInsets.only(
        top: 60.h,
        left: 24.h,
        right: 24.h,
        bottom: 20.h,
      ),
      child: Row(
        children: [
          // Same logo as homepage
          CustomImageView(
            imagePath: ImageConstant.img162x150,
            height: 57.h,
            width: 170.h,
            fit: BoxFit.contain,
          ),
        ],
      ),
    );
  }

  Widget _buildProfileTitle() {
    return Container(
      padding: EdgeInsets.only(left: 24.h, bottom: 32.h),
      alignment: Alignment.centerLeft,
      child: Obx(() => Text(
        tr('profile'),
        style: TextStyle(
          color: Colors.white,
          fontSize: 32.fSize,
          fontWeight: FontWeight.w600,
        ),
      )),
    );
  }

  Widget _buildMenuItems() {
    return Obx(() => Column(
      children: [
        _buildMenuItem(
          title: tr('personal_info'),
          onTap: () {
            Get.toNamed(AppRoutes.personalInfoScreen);
          },
        ),
        _buildMenuItem(
          title: tr('account_settings'),
          onTap: () {
            // TODO: Navigate to settings screen
            print('Account settings tapped');
          },
        ),
        _buildMenuItem(
          title: tr('my_services'),
          onTap: () {
            Get.toNamed(
              AppRoutes.serviceListScreen,
              arguments: {
                'isMyServices': true,
                'serviceGroupName': tr('my_services'),
              },
            );
          },
        ),
        _buildMenuItem(
          title: tr('wallet'),
          icon: Icons.account_balance_wallet,
          onTap: () {
            Get.toNamed(AppRoutes.walletScreen);
          },
        ),
        _buildMenuItem(
          title: tr('payment_methods'),
          icon: Icons.credit_card,
          onTap: () {
            Get.toNamed(AppRoutes.paymentMethodsScreen);
          },
        ),
        _buildLanguageMenuItem(),
        _buildLogoutMenuItem(),
      ],
    ));
  }

  Widget _buildMenuItem({
    required String title,
    required VoidCallback onTap,
    IconData? icon,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 24.h, vertical: 4.h),
        padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 0),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: Colors.white.withOpacity(0.1),
              width: 1,
            ),
          ),
        ),
        child: Row(
          children: [
            if (icon != null) ...[
              Icon(
                icon,
                color: Colors.white.withOpacity(0.8),
                size: 20.h,
              ),
              SizedBox(width: 12.h),
            ],
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18.fSize,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              color: Colors.white.withOpacity(0.6),
              size: 16.h,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLanguageMenuItem() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 24.h, vertical: 4.h),
      padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 0),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: Colors.white.withOpacity(0.1),
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Obx(() => Text(
              tr('app_language'),
              style: TextStyle(
                color: Colors.white,
                fontSize: 18.fSize,
                fontWeight: FontWeight.w400,
              ),
            )),
          ),
          Obx(() => DropdownButton<String>(
            value: controller.selectedLanguage.value,
            dropdownColor: appTheme.gray800,
            underline: SizedBox(),
            icon: Icon(
              Icons.arrow_drop_down,
              color: Colors.white.withOpacity(0.6),
            ),
            style: TextStyle(
              color: Colors.white,
              fontSize: 16.fSize,
            ),
            items: controller.languages.map((String language) {
              return DropdownMenuItem<String>(
                value: language,
                child: Text(
                  language,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16.fSize,
                  ),
                ),
              );
            }).toList(),
            onChanged: (String? newValue) {
              if (newValue != null) {
                controller.changeLanguage(newValue);
              }
            },
          )),
        ],
      ),
    );
  }

  Widget _buildLogoutMenuItem() {
    return Obx(() => GestureDetector(
      onTap: controller.isLoggingOut.value ? null : () {
        // Show confirmation dialog
        Get.dialog(
          AlertDialog(
            backgroundColor: appTheme.gray900,
            title: Text(
              'Выйти из аккаунта?',
              style: TextStyle(color: Colors.white),
            ),
            content: Text(
              'Вы уверены, что хотите выйти?',
              style: TextStyle(color: Colors.white70),
            ),
            actions: [
              TextButton(
                onPressed: () => Get.back(),
                child: Text(
                  'Отмена',
                  style: TextStyle(color: Colors.grey),
                ),
              ),
              TextButton(
                onPressed: () {
                  Get.back();
                  controller.logout();
                },
                child: Text(
                  'Выйти',
                  style: TextStyle(color: appTheme.colorFF8080),
                ),
              ),
            ],
          ),
        );
      },
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 24.h, vertical: 4.h),
        padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 0),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: Colors.white.withOpacity(0.1),
              width: 1,
            ),
          ),
        ),
        child: Row(
          children: [
            Icon(
              Icons.logout,
              color: controller.isLoggingOut.value 
                  ? Colors.grey 
                  : appTheme.colorFF8080,
              size: 20.h,
            ),
            SizedBox(width: 12.h),
            Expanded(
              child: Text(
                'Выйти',
                style: TextStyle(
                  color: controller.isLoggingOut.value 
                      ? Colors.grey 
                      : appTheme.colorFF8080,
                  fontSize: 18.fSize,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
            if (controller.isLoggingOut.value)
              SizedBox(
                width: 16.h,
                height: 16.h,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.grey),
                ),
              )
            else
              Icon(
                Icons.arrow_forward_ios,
                color: Colors.white.withOpacity(0.6),
                size: 16.h,
              ),
          ],
        ),
      ),
    ));
  }
}