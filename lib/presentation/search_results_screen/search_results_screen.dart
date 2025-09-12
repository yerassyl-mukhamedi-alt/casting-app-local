import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tween_s_application/core/app_export.dart';
import 'package:tween_s_application/presentation/search_results_screen/controller/search_results_controller.dart';
import 'package:tween_s_application/widgets/custom_image_view.dart';
import '../../widgets/common_bottom_navigation.dart';

class SearchResultsScreen extends GetWidget<SearchResultsController> {
  const SearchResultsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.grey[50],
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: Colors.black87),
            onPressed: () => Get.back(),
          ),
          title: Text(
            "Результаты поиска",
            style: TextStyle(
              fontSize: 20.fSize,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
        ),
        body: Column(
          children: [
            _buildFilterBar(),
            _buildResultsCount(),
            Expanded(
              child: _buildResultsList(),
            ),
          ],
        ),
        bottomNavigationBar: CommonBottomNavigation.buildBottomNavigation(selectedIndex: 1),
      ),
    );
  }

  Widget _buildFilterBar() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20.h, vertical: 16.v),
      color: Colors.white,
      child: Row(
        children: [
          _buildFilterChip("Все специальности", true),
          SizedBox(width: 8.h),
          _buildFilterChip("Фильтры", false),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, bool isActive) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.h, vertical: 8.v),
      decoration: BoxDecoration(
        color: isActive ? appTheme.colorFFFF7A : Colors.white,
        borderRadius: BorderRadius.circular(20.h),
        border: Border.all(
          color: isActive ? appTheme.colorFFFF7A : Colors.grey[300]!,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 14.fSize,
              fontWeight: FontWeight.w500,
              color: isActive ? Colors.white : Colors.black87,
            ),
          ),
          if (!isActive) ...[
            SizedBox(width: 4.h),
            Icon(
              Icons.tune,
              size: 16.adaptSize,
              color: Colors.black54,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildResultsCount() {
    return Container(
      width: double.maxFinite,
      padding: EdgeInsets.symmetric(horizontal: 20.h, vertical: 12.v),
      child: Text(
        "Найдено 156 специалистов",
        style: TextStyle(
          fontSize: 14.fSize,
          color: Colors.grey[600],
        ),
      ),
    );
  }

  Widget _buildResultsList() {
    return ListView.builder(
      padding: EdgeInsets.symmetric(horizontal: 20.h),
      itemCount: 10,
      itemBuilder: (context, index) {
        return _buildSpecialistCard(index);
      },
    );
  }

  Widget _buildSpecialistCard(int index) {
    return Container(
      margin: EdgeInsets.only(bottom: 16.v),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 200.v,
            width: double.maxFinite,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16.h),
                topRight: Radius.circular(16.h),
              ),
            ),
            child: Center(
              child: Icon(
                Icons.person,
                size: 50.adaptSize,
                color: Colors.grey[600],
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(16.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Иван Иванов",
                      style: TextStyle(
                        fontSize: 18.fSize,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    Row(
                      children: [
                        Icon(
                          Icons.star,
                          size: 16.adaptSize,
                          color: appTheme.colorFFFF7A,
                        ),
                        SizedBox(width: 4.h),
                        Text(
                          "4.8",
                          style: TextStyle(
                            fontSize: 14.fSize,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 8.v),
                Text(
                  "Актер театра и кино",
                  style: TextStyle(
                    fontSize: 14.fSize,
                    color: Colors.grey[600],
                  ),
                ),
                SizedBox(height: 12.v),
                Wrap(
                  spacing: 8.h,
                  runSpacing: 8.v,
                  children: [
                    _buildTag("Драма"),
                    _buildTag("Комедия"),
                    _buildTag("Театр"),
                  ],
                ),
                SizedBox(height: 12.v),
                Row(
                  children: [
                    Icon(
                      Icons.location_on_outlined,
                      size: 16.adaptSize,
                      color: Colors.grey[500],
                    ),
                    SizedBox(width: 4.h),
                    Text(
                      "Москва",
                      style: TextStyle(
                        fontSize: 14.fSize,
                        color: Colors.grey[600],
                      ),
                    ),
                    SizedBox(width: 16.h),
                    Icon(
                      Icons.attach_money,
                      size: 16.adaptSize,
                      color: Colors.grey[500],
                    ),
                    Text(
                      "от 50,000 ₽",
                      style: TextStyle(
                        fontSize: 14.fSize,
                        color: Colors.grey[600],
                      ),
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

  Widget _buildTag(String label) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.h, vertical: 6.v),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(16.h),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12.fSize,
          color: Colors.grey[700],
        ),
      ),
    );
  }
}