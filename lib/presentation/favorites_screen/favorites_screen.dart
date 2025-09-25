import 'package:flutter/material.dart';
import '../../core/app_export.dart';
import '../../widgets/common_bottom_navigation.dart';
import './controller/favorites_controller.dart';
import './widgets/favorite_service_card_widget.dart';

class FavoritesScreen extends StatelessWidget {
  FavoritesScreen({Key? key}) : super(key: key);

  final FavoritesController controller = Get.put(FavoritesController());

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
              // Header
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16.h, vertical: 16.h),
                decoration: BoxDecoration(
                  color: appTheme.whiteCustom.withValues(alpha: 0.95),
                  boxShadow: [
                    BoxShadow(
                      color: appTheme.gray900.withValues(alpha: 0.05),
                      blurRadius: 4,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Get.offAllNamed(AppRoutes.homeScreen),
                      child: Icon(
                        Icons.arrow_back,
                        color: appTheme.gray900,
                        size: 24.h,
                      ),
                    ),
                    SizedBox(width: 16.h),
                    Text(
                      'Избранное',
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: appTheme.gray900,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),

              // Content
              Expanded(
                child: Obx(() {
                if (controller.isLoading.value && controller.favorites.isEmpty) {
                  return Center(
                    child: CircularProgressIndicator(
                      color: appTheme.colorFF8080,
                    ),
                  );
                }

                if (controller.favorites.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.favorite_border,
                          size: 80.h,
                          color: appTheme.gray400,
                        ),
                        SizedBox(height: 16.h),
                        Text(
                          'У вас пока нет избранных услуг',
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: appTheme.gray600,
                          ),
                        ),
                        SizedBox(height: 8.h),
                        Text(
                          'Добавляйте понравившиеся услуги в избранное',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: appTheme.gray500,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  );
                }

                return RefreshIndicator(
                  onRefresh: controller.onRefresh,
                  color: appTheme.colorFF8080,
                  child: SingleChildScrollView(
                    physics: AlwaysScrollableScrollPhysics(),
                    child: Padding(
                      padding: EdgeInsets.all(16.h),
                      child: Column(
                        children: [
                          // Build rows of favorite services
                          ...List.generate(
                            (controller.favorites.length / 2).ceil(),
                            (rowIndex) => Padding(
                              padding: EdgeInsets.only(bottom: 16.h),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: FavoriteServiceCardWidget(
                                      favorite: controller.favorites[rowIndex * 2],
                                      onCardTap: () => controller.onServiceTap(
                                          controller.favorites[rowIndex * 2]),
                                      onFavoriteTap: () => controller.toggleFavorite(
                                          controller.favorites[rowIndex * 2]),
                                    ),
                                  ),
                                  SizedBox(width: 12.h),
                                  Expanded(
                                    child: (rowIndex * 2 + 1 < controller.favorites.length)
                                        ? FavoriteServiceCardWidget(
                                            favorite: controller.favorites[rowIndex * 2 + 1],
                                            onCardTap: () => controller.onServiceTap(
                                                controller.favorites[rowIndex * 2 + 1]),
                                            onFavoriteTap: () => controller.toggleFavorite(
                                                controller.favorites[rowIndex * 2 + 1]),
                                          )
                                        : Container(),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          
                          // Show More Button
                          if (controller.currentPage.value <= controller.totalPages.value)
                            Padding(
                              padding: EdgeInsets.only(top: 8.h, bottom: 24.h),
                              child: controller.isLoading.value
                                  ? CircularProgressIndicator(
                                      color: appTheme.colorFF8080,
                                    )
                                  : GestureDetector(
                                      onTap: controller.onShowMoreTap,
                                      child: Container(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 24.h,
                                          vertical: 12.h,
                                        ),
                                        decoration: BoxDecoration(
                                          color: appTheme.colorFF8080,
                                          borderRadius: BorderRadius.circular(24.h),
                                        ),
                                        child: Text(
                                          'Показать больше',
                                          style: theme.textTheme.bodyMedium?.copyWith(
                                            color: appTheme.whiteCustom,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    ),
                            ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
            ),
          ],
        ),
        ),
      ),
      bottomNavigationBar: CommonBottomNavigation.buildBottomNavigation(selectedIndex: 1),
    );
  }
}