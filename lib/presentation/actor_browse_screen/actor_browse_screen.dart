import 'package:flutter/material.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_image_view.dart';
import '../../widgets/common_bottom_navigation.dart';
import './controller/actor_browse_controller.dart';
import './widgets/actor_card_widget.dart';

class ActorBrowseScreen extends StatelessWidget {
  ActorBrowseScreen({Key? key}) : super(key: key);

  final ActorBrowseController controller = Get.put(ActorBrowseController());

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
          
            opacity: 0.3,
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
                        hintText: 'Актер',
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
                          return ActorCardWidget(
                            actor: controller.actors[index],
                            onCardTap: () => controller
                                .onActorCardTap(controller.actors[index]),
                            onFavoriteTap: () => controller
                                .onFavoriteTap(controller.actors[index]),
                          );
                        },
                        childCount: controller.actors.length,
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
