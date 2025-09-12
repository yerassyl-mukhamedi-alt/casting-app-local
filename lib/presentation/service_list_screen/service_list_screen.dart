import 'package:flutter/material.dart';

import '../../core/app_export.dart';
import '../../core/localization/localization_service.dart';
import '../../widgets/custom_image_view.dart';
import '../../widgets/common_bottom_navigation.dart';
import './controller/service_list_controller.dart';
import './widgets/service_card_widget.dart';

class ServiceListScreen extends StatelessWidget {
  ServiceListScreen({Key? key}) : super(key: key);

  final ServiceListController controller = Get.put(ServiceListController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(ImageConstant.imgGroupGray90007891x391),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          children: [
            // Header
            Padding(
              padding: EdgeInsets.only(
                left: 16.h,
                right: 16.h,
                top: 64.h,
                bottom: 16.h,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomImageView(
                    imagePath: ImageConstant.img162x150,
                    height: 57.h,
                    width: 170.h,
                    fit: BoxFit.contain,
                  ),
                  Row(
                    children: [
                      // Favorites icon
                      GestureDetector(
                        onTap: () => Get.toNamed(AppRoutes.favoritesScreen),
                        child: Container(
                          height: 40.h,
                          width: 40.h,
                          decoration: BoxDecoration(
                            color: appTheme.whiteCustom,
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: CustomImageView(
                              imagePath: ImageConstant.imgHeart,
                              height: 20.h,
                              width: 20.h,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 16.h),
                      // Back button
                      GestureDetector(
                        onTap: () => Get.back(),
                        child: Row(
                          children: [
                            CustomImageView(
                              imagePath: ImageConstant.imgArrowleft,
                              height: 9.h,
                              width: 13.h,
                            ),
                            SizedBox(width: 8.h),
                            Text(
                              'Назад',
                              style: TextStyleHelper.instance.body14SemiBoldMontserrat.copyWith(
                                  color: appTheme.whiteCustom, height: 1.29),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Title Section (only show for my services)
            if (controller.isMyServicesMode)
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 21.h, vertical: 16.h),
                child: Obx(() => Text(
                  tr('my_services'),
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24.fSize,
                    fontWeight: FontWeight.w600,
                  ),
                )),
              ),
            
            // Search Bar
            Container(
              margin: EdgeInsets.only(left: 16.h, right: 16.h, top: 8.h, bottom: 16.h),
              height: 40.h,
              decoration: BoxDecoration(
                color: appTheme.whiteCustom,
                borderRadius: BorderRadius.circular(8.h),
                border: Border.all(color: appTheme.colorFF8080),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: controller.searchController,
                      onChanged: (value) => controller.onSearchChanged(value),
                      decoration: InputDecoration(
                        hintText: 'Поиск услуг',
                        hintStyle: TextStyleHelper.instance.body13Regular,
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(horizontal: 16.h),
                      ),
                      style: TextStyleHelper.instance.body13Regular,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(right: 16.h),
                    child: CustomImageView(
                      imagePath: ImageConstant.imgVectorGray600,
                      height: 15.h,
                      width: 15.h,
                    ),
                  ),
                ],
              ),
            ),

            // Actor Grid with Show More Button
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.h),
                child: Obx(() => CustomScrollView(
                  slivers: [
                    // Grid of actors
                    SliverGrid(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 0.5,
                        crossAxisSpacing: 12.h,
                        mainAxisSpacing: 16.h,
                      ),
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          return ServiceCardWidget(
                            service: controller.services[index],
                            onCardTap: () => controller
                                .onServiceCardTap(controller.services[index]),
                            onFavoriteTap: () => controller
                                .onFavoriteTap(controller.services[index]),
                          );
                        },
                        childCount: controller.services.length,
                      ),
                    ),
                    
                    // Show More Button at the end
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.only(top: 24.h, bottom: 100.h),
                        child: Center(
                          child: GestureDetector(
                            onTap: () => controller.onShowMoreTap(),
                            child: Text(
                              'Показать больше',
                              style: TextStyleHelper.instance.body12Bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                )),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: CommonBottomNavigation.buildBottomNavigation(selectedIndex: 1),
    );
  }
}
