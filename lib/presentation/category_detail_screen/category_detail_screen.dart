import 'package:flutter/material.dart';
import '../../core/app_export.dart';
import '../../widgets/custom_image_view.dart';
import '../../widgets/common_bottom_navigation.dart';
import './controller/category_detail_controller.dart';
import './widgets/service_group_card_widget.dart';

class CategoryDetailScreen extends StatelessWidget {
  CategoryDetailScreen({Key? key}) : super(key: key);

  final CategoryDetailController controller = Get.put(CategoryDetailController());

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
              // Header with city dropdown
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16.h, vertical: 16.h),
                child: Row(
                  children: [
                    // Logo
                    CustomImageView(
                      imagePath: ImageConstant.img162x150,
                      height: 40.h,
                      width: 100.h,
                      fit: BoxFit.contain,
                    ),
                    // Category name - centered
                    Expanded(
                      child: Center(
                        child: Text(
                          controller.categoryName,
                          style: TextStyleHelper.instance.body14Bold.copyWith(
                            color: appTheme.whiteCustom,
                            fontSize: 16.fSize,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                    // Spacer to balance the layout
                    SizedBox(width: 100.h),
                  ],
                ),
              ),

              // Content
              Expanded(
                child: Obx(() {
                  if (controller.isLoading.value) {
                    return Center(
                      child: CircularProgressIndicator(
                        color: appTheme.colorFF8080,
                      ),
                    );
                  }

                  if (controller.error.value.isNotEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.error_outline,
                            size: 60.h,
                            color: appTheme.colorFF8080,
                          ),
                          SizedBox(height: 16.h),
                          Text(
                            controller.error.value,
                            style: TextStyleHelper.instance.body14Medium.copyWith(
                              color: appTheme.whiteCustom,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: 24.h),
                          GestureDetector(
                            onTap: controller.fetchCategoryDetails,
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 24.h,
                                vertical: 12.h,
                              ),
                              decoration: BoxDecoration(
                                color: appTheme.colorFF8080,
                                borderRadius: BorderRadius.circular(8.h),
                              ),
                              child: Text(
                                'Попробовать снова',
                                style: TextStyleHelper.instance.body14Bold.copyWith(
                                  color: appTheme.whiteCustom,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }

                  final categoryDetail = controller.categoryDetail.value;
                  if (categoryDetail == null || 
                      categoryDetail.subcategory == null || 
                      categoryDetail.subcategory!.isEmpty) {
                    return Center(
                      child: Text(
                        'Нет доступных подкатегорий',
                        style: TextStyleHelper.instance.body14Medium.copyWith(
                          color: appTheme.whiteCustom,
                          fontSize: 16.fSize,
                        ),
                      ),
                    );
                  }

                  return SingleChildScrollView(
                    padding: EdgeInsets.symmetric(horizontal: 16.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ...categoryDetail.subcategory!.map((subcategory) {
                          return Padding(
                            padding: EdgeInsets.only(bottom: 24.h),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Subcategory Title
                                Padding(
                                  padding: EdgeInsets.only(bottom: 16.h),
                                  child: Center(
                                    child: Text(
                                      subcategory.name ?? '',
                                      style: TextStyleHelper.instance.body14Bold.copyWith(
                                        color: appTheme.whiteCustom,
                                        fontSize: 20.fSize,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                ),
                                
                                // Service Group Cards Grid
                                if (subcategory.servicesGroup != null &&
                                    subcategory.servicesGroup!.isNotEmpty)
                                  GridView.builder(
                                    shrinkWrap: true,
                                    physics: NeverScrollableScrollPhysics(),
                                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: 2,
                                      crossAxisSpacing: 12.h,
                                      mainAxisSpacing: 12.h,
                                      childAspectRatio: 1.5,
                                    ),
                                    itemCount: subcategory.servicesGroup!.length,
                                    itemBuilder: (context, index) {
                                      final serviceGroup = subcategory.servicesGroup![index];
                                      return ServiceGroupCardWidget(
                                        serviceGroup: serviceGroup,
                                        onTap: () => controller.onServiceGroupTap(serviceGroup),
                                      );
                                    },
                                  ),
                              ],
                            ),
                          );
                        }).toList(),
                        SizedBox(height: 80.h), // Bottom padding
                      ],
                    ),
                  );
                }),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: CommonBottomNavigation.buildBottomNavigation(),
    );
  }
}