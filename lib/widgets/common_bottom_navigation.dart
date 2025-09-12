import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../core/app_export.dart';
import '../core/localization/localization_service.dart';
import './custom_bottom_navigation_bar.dart';

class CommonBottomNavigation {
  static Widget buildBottomNavigation({int? selectedIndex}) {
    return Obx(() => CustomBottomNavigationBar(
      selectedIndex: selectedIndex ?? 0,
      items: [
        CustomBottomNavigationItem(
          iconPath: ImageConstant.imgHome,
          routeName: AppRoutes.homeScreen,
          label: tr('home'),
        ),
        CustomBottomNavigationItem(
          iconPath: ImageConstant.imgFavorite,
          routeName: AppRoutes.favoritesScreen,
          label: tr('favorites'),
        ),
        CustomBottomNavigationItem(
          iconPath: ImageConstant.imgPlus,
          routeName: AppRoutes.serviceSelectionScreen,
          label: 'Добавить', // Keep static for now
        ),
        CustomBottomNavigationItem(
          iconPath: ImageConstant.imgChat,
          routeName: AppRoutes.messagesScreen,
          label: tr('messages'),
        ),
        CustomBottomNavigationItem(
          iconPath: ImageConstant.imgProfile,
          routeName: AppRoutes.profileScreen,
          label: tr('profile'),
        ),
      ],
      onItemTapped: (index) {
        switch (index) {
          case 0:
            Get.offNamed(AppRoutes.homeScreen);
            break;
          case 1:
            Get.offNamed(AppRoutes.favoritesScreen);
            break;
          case 2:
            Get.toNamed(AppRoutes.serviceSelectionScreen);
            break;
          case 3:
            Get.offNamed(AppRoutes.messagesScreen);
            break;
          case 4:
            Get.offNamed(AppRoutes.profileScreen);
            break;
        }
      },
    ));
  }
}