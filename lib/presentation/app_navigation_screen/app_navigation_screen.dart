import 'package:flutter/material.dart';

import '../../core/app_export.dart';
import './controller/app_navigation_controller.dart';

// ignore_for_file: must_be_immutable

class AppNavigationScreen extends GetWidget<AppNavigationController> {
  const AppNavigationScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Color(0XFFFFFFFF),
        body: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Container(
                  padding: EdgeInsets.only(top: 10.h),
                  child: Column(
                    children: [
                      _buildScreenTitle(
                        context,
                        screenTitle: "чат",
                        onTapScreenTitle: () =>
                            onTapScreenTitle(context, AppRoutes.messagesScreen),
                      ),
                      _buildScreenTitle(
                        context,
                        screenTitle: "ВХОД",
                        onTapScreenTitle: () => onTapScreenTitle(
                            context, AppRoutes.registrationScreen),
                      ),
                      _buildScreenTitle(
                        context,
                        screenTitle: "добавить услугу",
                        onTapScreenTitle: () => onTapScreenTitle(
                            context, AppRoutes.serviceSelectionScreen),
                      ),
                      _buildScreenTitle(
                        context,
                        screenTitle: "Главная_мобилка",
                        onTapScreenTitle: () =>
                            onTapScreenTitle(context, AppRoutes.homeScreen),
                      ),
                      _buildScreenTitle(
                        context,
                        screenTitle: "специалисты услуга",
                        onTapScreenTitle: () => onTapScreenTitle(
                            context, AppRoutes.specialistRegistrationScreen),
                      ),
                      _buildScreenTitle(
                        context,
                        screenTitle: "кастинг услуга",
                        onTapScreenTitle: () => onTapScreenTitle(context,
                            AppRoutes.castingServiceRegistrationScreen),
                      ),
                      _buildScreenTitle(
                        context,
                        screenTitle: "КАСТИНГ Карточка товара / Услуги",
                        onTapScreenTitle: () => onTapScreenTitle(
                            context, AppRoutes.actorProfileScreen),
                      ),
                      _buildScreenTitle(
                        context,
                        screenTitle: "расширенный поиск кастинг",
                        onTapScreenTitle: () => onTapScreenTitle(
                            context, AppRoutes.castingFilterScreen),
                      ),
                      _buildScreenTitle(
                        context,
                        screenTitle: "навыки вождения",
                        onTapScreenTitle: () => onTapScreenTitle(
                            context, AppRoutes.advancedCastingFilterScreen),
                      ),
                      _buildScreenTitle(
                        context,
                        screenTitle: "специалисты категории",
                        onTapScreenTitle: () => onTapScreenTitle(
                            context, AppRoutes.filmProductionTeamsScreen),
                      ),
                      _buildScreenTitle(
                        context,
                        screenTitle: "результаты поиска",
                        onTapScreenTitle: () => onTapScreenTitle(
                            context, AppRoutes.actorBrowseScreen),
                      ),
                      _buildScreenTitle(
                        context,
                        screenTitle: "животные",
                        onTapScreenTitle: () => onTapScreenTitle(
                            context, AppRoutes.animalRegistrationScreen),
                      ),
                      _buildScreenTitle(
                        context,
                        screenTitle: "аренда техники",
                        onTapScreenTitle: () => onTapScreenTitle(
                            context, AppRoutes.equipmentRegistrationScreen),
                      ),
                    ],
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  /// Common widget
  Widget _buildScreenTitle(
    BuildContext context, {
    required String screenTitle,
    Function? onTapScreenTitle,
  }) {
    return GestureDetector(
      onTap: () {
        onTapScreenTitle?.call();
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20.h),
        decoration: BoxDecoration(color: Color(0XFFFFFFFF)),
        child: Column(
          children: [
            SizedBox(height: 10.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  screenTitle,
                  textAlign: TextAlign.center,
                  style: TextStyleHelper.instance.title20RegularRoboto
                      .copyWith(color: Color(0XFF000000)),
                ),
                Icon(
                  Icons.arrow_forward,
                  color: Color(0XFF343330),
                )
              ],
            ),
            SizedBox(height: 10.h),
            Divider(height: 1.h, thickness: 1.h, color: Color(0XFFD2D2D2)),
          ],
        ),
      ),
    );
  }

  /// Common click event
  void onTapScreenTitle(BuildContext context, String routeName) {
    Get.toNamed(routeName);
  }
}
