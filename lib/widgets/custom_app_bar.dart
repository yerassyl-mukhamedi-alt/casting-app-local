import 'package:flutter/material.dart';

import '../core/app_export.dart';
import './custom_image_view.dart';

/**
 * CustomAppBar - A flexible AppBar component that supports logo display and customizable back navigation
 * 
 * @param logoImagePath - Optional path to logo image (null hides logo)
 * @param logoWidth - Width of the logo image 
 * @param logoHeight - Height of the logo image
 * @param backIcon - Path to back arrow icon
 * @param backText - Text displayed next to back arrow
 * @param onBackPressed - Callback function when back button is tapped
 * @param showBackButton - Whether to show the back button
 * @param backgroundColor - Background color of the app bar
 * @param backTextColor - Color of the back button text
 * @param height - Height of the app bar
 * @param horizontalPadding - Horizontal padding of the app bar content
 * @param verticalPadding - Vertical padding of the app bar content
 */
class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({
    Key? key,
    this.logoImagePath,
    this.logoWidth,
    this.logoHeight,
    this.backIcon,
    this.backText,
    this.onBackPressed,
    this.showBackButton,
    this.backgroundColor,
    this.backTextColor,
    this.height,
    this.horizontalPadding,
    this.verticalPadding,
  }) : super(key: key);

  /// Optional path to logo image - if null, logo is not displayed
  final String? logoImagePath;

  /// Width of the logo image
  final double? logoWidth;

  /// Height of the logo image
  final double? logoHeight;

  /// Path to back arrow icon
  final String? backIcon;

  /// Text displayed next to back arrow
  final String? backText;

  /// Callback function when back button is tapped
  final VoidCallback? onBackPressed;

  /// Whether to show the back button
  final bool? showBackButton;

  /// Background color of the app bar
  final Color? backgroundColor;

  /// Color of the back button text
  final Color? backTextColor;

  /// Height of the app bar
  final double? height;

  /// Horizontal padding of the app bar content
  final double? horizontalPadding;

  /// Vertical padding of the app bar content
  final double? verticalPadding;

  @override
  Size get preferredSize => Size.fromHeight(height ?? 114.h);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: backgroundColor ?? appTheme.transparentCustom,
      elevation: 0,
      automaticallyImplyLeading: false,
      toolbarHeight: height ?? 114.h,
      flexibleSpace: Container(
        padding: EdgeInsets.symmetric(
          horizontal: horizontalPadding ?? 16.h,
          vertical: verticalPadding ?? 16.h,
        ),
        child: _buildAppBarContent(),
      ),
    );
  }

  Widget _buildAppBarContent() {
    final shouldShowBackButton = showBackButton ?? true;
    final hasLogo = logoImagePath != null;

    if (hasLogo) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildLogoSection(),
          if (shouldShowBackButton) _buildBackButton(),
        ],
      );
    } else {
      return Row(
        children: [
          if (shouldShowBackButton) _buildBackButton(),
        ],
      );
    }
  }

  Widget _buildLogoSection() {
    return CustomImageView(
      imagePath: logoImagePath!,
      width: logoWidth ?? 228.h,
      height: logoHeight ?? 114.h,
      fit: BoxFit.contain,
    );
  }

  Widget _buildBackButton() {
    return InkWell(
      onTap: onBackPressed ?? () => Navigator.of(Get.context!).pop(),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          CustomImageView(
            imagePath: backIcon ?? ImageConstant.imgArrowleft,
            height: 9.h,
            width: 13.h,
          ),
          SizedBox(width: 8.h),
          Text(
            backText ?? 'Назад',
            style: TextStyleHelper.instance.body14SemiBoldMontserrat.copyWith(
                color: backTextColor ?? appTheme.whiteCustom, height: 1.29),
          ),
        ],
      ),
    );
  }
}
