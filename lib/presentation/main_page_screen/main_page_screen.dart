import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tween_s_application/core/app_export.dart';
import 'package:tween_s_application/presentation/main_page_screen/controller/main_page_controller.dart';
import 'package:tween_s_application/widgets/custom_image_view.dart';
import '../../widgets/common_bottom_navigation.dart';
import '../../data/models/service_model.dart';

class MainPageScreen extends GetWidget<MainPageController> {
  const MainPageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(MainPageController());
    return SafeArea(
      child: Scaffold(
        body: Container(
          width: double.maxFinite,
          height: double.maxFinite,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xFFF5F5F5),
                Color(0xFFFFFFFF),
              ],
            ),
          ),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(),
                SizedBox(height: 30.v),
                _buildSearchBar(),
                SizedBox(height: 20.v),
                _buildGenerateButton(),
                SizedBox(height: 40.v),
                _buildServicesSection(),
                SizedBox(height: 40.v),
                _buildCategories(),
                SizedBox(height: 40.v),
              ],
            ),
          ),
        ),
        bottomNavigationBar: CommonBottomNavigation.buildBottomNavigation(selectedIndex: 0),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.maxFinite,
      padding: EdgeInsets.symmetric(
        horizontal: 20.h,
        vertical: 20.v,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Добро пожаловать!",
            style: TextStyle(
              fontSize: 28.fSize,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          SizedBox(height: 8.v),
          Text(
            "Найдите идеальных специалистов для вашего проекта",
            style: TextStyle(
              fontSize: 16.fSize,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20.h),
      padding: EdgeInsets.symmetric(horizontal: 16.h),
      height: 56.v,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.h),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            spreadRadius: 0,
            blurRadius: 10,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(
            Icons.search,
            color: Colors.grey[500],
            size: 24.adaptSize,
          ),
          SizedBox(width: 12.h),
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: "Поиск специалистов...",
                hintStyle: TextStyle(
                  color: Colors.grey[400],
                  fontSize: 16.fSize,
                ),
                border: InputBorder.none,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategories() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Категории",
            style: TextStyle(
              fontSize: 22.fSize,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          SizedBox(height: 20.v),
          _buildCategoryCard(
            title: "Специалисты",
            description: "Актеры, модели, танцоры и другие таланты",
            icon: Icons.people_alt_outlined,
            onTap: () {
              Get.toNamed(AppRoutes.searchResultsScreen);
            },
          ),
          SizedBox(height: 16.v),
          _buildCategoryCard(
            title: "Оборудование",
            description: "Камеры, свет, звук и другая техника",
            icon: Icons.videocam_outlined,
            onTap: () {},
          ),
          SizedBox(height: 16.v),
          _buildCategoryCard(
            title: "Локации",
            description: "Студии, площадки для съемок",
            icon: Icons.location_on_outlined,
            onTap: () {},
          ),
          SizedBox(height: 16.v),
          _buildCategoryCard(
            title: "Услуги",
            description: "Гримеры, костюмеры, кейтеринг",
            icon: Icons.handyman_outlined,
            onTap: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildGenerateButton() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20.h),
      child: ElevatedButton(
        onPressed: () {
          print('Button clicked!');
          controller.generateRandomServices();
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: appTheme.colorFFFF7A,
          foregroundColor: Colors.black87,
          padding: EdgeInsets.symmetric(
            horizontal: 24.h,
            vertical: 16.v,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.h),
          ),
          elevation: 2,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.auto_awesome,
              size: 24.adaptSize,
            ),
            SizedBox(width: 8.h),
            Text(
              "Сгенерировать 4 случайные услуги",
              style: TextStyle(
                fontSize: 16.fSize,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildServicesSection() {
    return Obx(() {
      if (controller.mainPageModelObj.value.services.isEmpty) {
        return SizedBox.shrink();
      }
      
      return Container(
        padding: EdgeInsets.symmetric(horizontal: 20.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Рекомендуемые услуги",
              style: TextStyle(
                fontSize: 22.fSize,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            SizedBox(height: 20.v),
            SizedBox(
              height: 280.v,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: controller.mainPageModelObj.value.services.length,
                separatorBuilder: (context, index) => SizedBox(width: 16.h),
                itemBuilder: (context, index) {
                  final service = controller.mainPageModelObj.value.services[index];
                  return _buildServiceCard(service);
                },
              ),
            ),
          ],
        ),
      );
    });
  }

  Widget _buildServiceCard(ServiceModel service) {
    return Container(
      width: 200.h,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.h),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            spreadRadius: 0,
            blurRadius: 10,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(16.h),
            ),
            child: CustomImageView(
              imagePath: service.imageUrl,
              height: 120.v,
              width: 200.h,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: EdgeInsets.all(12.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  service.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 14.fSize,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                SizedBox(height: 4.v),
                Text(
                  service.category,
                  style: TextStyle(
                    fontSize: 12.fSize,
                    color: Colors.grey[600],
                  ),
                ),
                SizedBox(height: 8.v),
                Row(
                  children: [
                    Icon(
                      Icons.location_on_outlined,
                      size: 14.adaptSize,
                      color: Colors.grey[500],
                    ),
                    SizedBox(width: 4.h),
                    Text(
                      service.location,
                      style: TextStyle(
                        fontSize: 12.fSize,
                        color: Colors.grey[500],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8.v),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "${service.price.toStringAsFixed(0)} ₸",
                      style: TextStyle(
                        fontSize: 16.fSize,
                        fontWeight: FontWeight.bold,
                        color: appTheme.colorFFFF7A,
                      ),
                    ),
                    Row(
                      children: [
                        Icon(
                          Icons.star,
                          size: 14.adaptSize,
                          color: Colors.amber,
                        ),
                        SizedBox(width: 2.h),
                        Text(
                          service.rating.toStringAsFixed(1),
                          style: TextStyle(
                            fontSize: 12.fSize,
                            color: Colors.grey[700],
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(width: 2.h),
                        Text(
                          "(${service.reviewsCount})",
                          style: TextStyle(
                            fontSize: 11.fSize,
                            color: Colors.grey[500],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryCard({
    required String title,
    required String description,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16.h),
      child: Container(
        padding: EdgeInsets.all(20.h),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.h),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              spreadRadius: 0,
              blurRadius: 10,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 56.adaptSize,
              height: 56.adaptSize,
              decoration: BoxDecoration(
                color: appTheme.colorFFFF7A.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12.h),
              ),
              child: Icon(
                icon,
                color: appTheme.colorFFFF7A,
                size: 28.adaptSize,
              ),
            ),
            SizedBox(width: 16.h),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 18.fSize,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(height: 4.v),
                  Text(
                    description,
                    style: TextStyle(
                      fontSize: 14.fSize,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              color: Colors.grey[400],
              size: 20.adaptSize,
            ),
          ],
        ),
      ),
    );
  }
}