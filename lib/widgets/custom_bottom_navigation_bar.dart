import 'package:flutter/material.dart';

import '../core/app_export.dart';
import './custom_image_view.dart';

/**
 * CustomBottomNavigationBar - A reusable bottom navigation bar component
 * 
 * This component provides a customizable bottom navigation bar with support for
 * multiple navigation items, theming, and responsive design.
 * 
 * @param items - List of navigation items with icons and routes
 * @param selectedIndex - Currently selected navigation item index
 * @param onItemTapped - Callback function when navigation item is tapped
 * @param backgroundColor - Background color of the navigation bar
 * @param shadowColor - Color of the shadow effect
 * @param shadowBlurRadius - Blur radius of the shadow
 * @param height - Height of the navigation bar
 */
class CustomBottomNavigationBar extends StatelessWidget {
  const CustomBottomNavigationBar({
    Key? key,
    required this.items,
    this.selectedIndex,
    this.onItemTapped,
    this.backgroundColor,
    this.shadowColor,
    this.shadowBlurRadius,
    this.height,
  }) : super(key: key);

  /// List of navigation items with their properties
  final List<CustomBottomNavigationItem> items;

  /// Current selected index of the navigation bar
  final int? selectedIndex;

  /// Callback function triggered when a navigation item is tapped
  final Function(int)? onItemTapped;

  /// Background color of the navigation bar
  final Color? backgroundColor;

  /// Color of the shadow effect
  final Color? shadowColor;

  /// Blur radius of the shadow effect
  final double? shadowBlurRadius;

  /// Height of the navigation bar
  final double? height;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height ?? 69.h,
      decoration: BoxDecoration(
        color: backgroundColor ?? appTheme.colorFF1616,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(12.h),
          topRight: Radius.circular(12.h),
        ),
        boxShadow: [
          BoxShadow(
            color: shadowColor ?? appTheme.whiteCustom.withAlpha(77),
            blurRadius: shadowBlurRadius ?? 9.h,
            spreadRadius: 0,
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(items.length, (index) {
          final item = items[index];
          final isSelected = selectedIndex == index;

          return InkWell(
            onTap: () {
              if (onItemTapped != null) {
                onItemTapped!(index);
              }
            },
            child: Padding(
              padding: EdgeInsets.all(8.h),
              child: CustomImageView(
                imagePath: item.iconPath,
                height: item.height ?? 24.h,
                width: item.width ?? 24.h,
                fit: BoxFit.contain,
              ),
            ),
          );
        }),
      ),
    );
  }
}

/// Data model for bottom navigation items
class CustomBottomNavigationItem {
  const CustomBottomNavigationItem({
    required this.iconPath,
    required this.routeName,
    this.label,
    this.height,
    this.width,
  });

  /// Path to the icon image (SVG or PNG)
  final String iconPath;

  /// Route name for navigation
  final String routeName;

  /// Optional label for the navigation item
  final String? label;

  /// Custom height for the icon
  final double? height;

  /// Custom width for the icon
  final double? width;
}
