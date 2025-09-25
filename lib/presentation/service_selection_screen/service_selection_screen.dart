import 'package:flutter/material.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_image_view.dart';
import '../../widgets/common_bottom_navigation.dart';
import './controller/service_selection_controller.dart';
import './widgets/service_card_widget.dart';

class ServiceSelectionScreen extends StatelessWidget {
  ServiceSelectionScreen({Key? key}) : super(key: key);

  final ServiceSelectionController controller = Get.put(ServiceSelectionController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appTheme.blackCustom,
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
            // Header Section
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
                          style: TextStyleHelper
                              .instance.body14SemiBoldMontserrat
                              .copyWith(
                                  color: appTheme.whiteCustom, height: 1.29),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 36.h),
            // Main Question
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.h),
              child: Text(
                'Какую услугу вы хотите добавить?',
                textAlign: TextAlign.center,
                style: TextStyleHelper.instance.headline24SemiBoldMontserrat
                    .copyWith(height: 0.96),
              ),
            ),
            SizedBox(height: 20.h),
            // Test Button (only for debugging)
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.h),
              child: ElevatedButton(
                onPressed: () => controller.testAllRegistrationForms(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                ),
                child: Text(
                  '🧪 TEST ALL FORMS (DEBUG)',
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            SizedBox(height: 40.h),
            // Services Grid
            Expanded(
              child: Obx(() => controller.isLoading.value
                  ? Center(
                      child: CircularProgressIndicator(
                        color: appTheme.colorFFF78D,
                      ),
                    )
                  : controller.services.length < 6
                      ? Center(
                          child: Text(
                            'Загрузка категорий...',
                            style: TextStyleHelper.instance.body14Medium.copyWith(
                              color: appTheme.whiteCustom,
                            ),
                          ),
                        )
                      : Padding(
                          padding: EdgeInsets.symmetric(horizontal: 33.h),
                          child: Column(
                            children: [
                              // First Row
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  ServiceCardWidget(
                                    service: controller.services[0],
                                    onTap: () => controller.selectService(controller.services[0].serviceType?.value ?? 'casting'),
                                  ),
                                  ServiceCardWidget(
                                    service: controller.services[1],
                                    onTap: () => controller.selectService(controller.services[1].serviceType?.value ?? 'specialists'),
                                  ),
                                  ServiceCardWidget(
                                    service: controller.services[2],
                                    onTap: () => controller.selectService(controller.services[2].serviceType?.value ?? 'props'),
                                  ),
                                ],
                              ),
                              SizedBox(height: 18.h),
                              // Second Row
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  ServiceCardWidget(
                                    service: controller.services[3],
                                    onTap: () => controller.selectService(controller.services[3].serviceType?.value ?? 'equipment'),
                                  ),
                                  ServiceCardWidget(
                                    service: controller.services[4],
                                    onTap: () => controller.selectService(controller.services[4].serviceType?.value ?? 'locations'),
                                  ),
                                  ServiceCardWidget(
                                    service: controller.services[5],
                                    onTap: () => controller.selectService(controller.services[5].serviceType?.value ?? 'animals'),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        )),
            ),
          ],
        ),
      ),
      bottomNavigationBar: CommonBottomNavigation.buildBottomNavigation(selectedIndex: 2),
    );
  }
}
