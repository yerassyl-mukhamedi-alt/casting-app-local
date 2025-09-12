import 'package:flutter/material.dart';

import '../core/app_export.dart';
import './custom_image_view.dart';

/// Custom button component that supports various button styles and configurations
///
/// Supports different button variants:
/// - IconButton: Icon-only button with circular background
/// - TextWithIcon: Text button with icon
/// - TextOnly: Text-only button
/// - BackButton: Navigation back button
///
/// Parameters:
/// - variant: Button style variant (required)
/// - onPressed: Callback function when button is pressed
/// - text: Button text content
/// - iconPath: Path to icon/image asset
/// - backgroundColor: Button background color
/// - textColor: Button text color
/// - borderColor: Button border color
/// - width: Button width
/// - height: Button height
/// - padding: Internal padding
/// - borderRadius: Corner radius
/// - fontSize: Text font size
/// - fontWeight: Text font weight
/// - isEnabled: Whether button is enabled
class CustomButton extends StatelessWidget {
  const CustomButton({
    Key? key,
    required this.variant,
    this.onPressed,
    this.text,
    this.iconPath,
    this.backgroundColor,
    this.textColor,
    this.borderColor,
    this.width,
    this.height,
    this.padding,
    this.borderRadius,
    this.fontSize,
    this.fontWeight,
    this.isEnabled = true,
  }) : super(key: key);

  /// Button style variant
  final CustomButtonVariant variant;

  /// Callback function when button is pressed
  final VoidCallback? onPressed;

  /// Button text content
  final String? text;

  /// Path to icon/image asset
  final String? iconPath;

  /// Button background color
  final Color? backgroundColor;

  /// Button text color
  final Color? textColor;

  /// Button border color
  final Color? borderColor;

  /// Button width
  final double? width;

  /// Button height
  final double? height;

  /// Internal padding
  final EdgeInsets? padding;

  /// Corner radius
  final double? borderRadius;

  /// Text font size
  final double? fontSize;

  /// Text font weight
  final FontWeight? fontWeight;

  /// Whether button is enabled
  final bool isEnabled;

  @override
  Widget build(BuildContext context) {
    switch (variant) {
      case CustomButtonVariant.iconButton:
        return _buildIconButton();
      case CustomButtonVariant.textWithIcon:
        return _buildTextWithIconButton();
      case CustomButtonVariant.textOnly:
        return _buildTextOnlyButton();
      case CustomButtonVariant.backButton:
        return _buildBackButton();
      default:
        return _buildIconButton();
    }
  }

  Widget _buildIconButton() {
    return SizedBox(
      width: width ?? 34.h,
      height: height ?? 34.h,
      child: ElevatedButton(
        onPressed: isEnabled ? onPressed : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor ?? appTheme.whiteCustom,
          padding: padding ?? EdgeInsets.all(8.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 17.h),
          ),
          elevation: 1,
          shadowColor: appTheme.greyCustom.withAlpha(77),
        ),
        child: iconPath != null
            ? CustomImageView(
                imagePath: iconPath!,
                height: 16.h,
                width: 16.h,
              )
            : Icon(
                Icons.favorite_border,
                size: 16.h,
                color: appTheme.greyCustom,
              ),
      ),
    );
  }

  Widget _buildTextWithIconButton() {
    return SizedBox(
      width: width,
      height: height ?? 48.h,
      child: OutlinedButton(
        onPressed: isEnabled ? onPressed : null,
        style: OutlinedButton.styleFrom(
          backgroundColor: backgroundColor ?? appTheme.transparentCustom,
          side: BorderSide(
            color: borderColor ?? appTheme.colorFFFF6B,
            width: 1.h,
          ),
          padding:
              padding ?? EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 8.h),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              text ?? 'Button',
              style: TextStyleHelper.instance.textStyle40
                  .copyWith(color: textColor ?? appTheme.colorFFFF6B),
            ),
            if (iconPath != null) ...[
              SizedBox(width: 8.h),
              CustomImageView(
                imagePath: iconPath!,
                height: 24.h,
                width: 24.h,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildTextOnlyButton() {
    return TextButton(
      onPressed: isEnabled ? onPressed : null,
      style: TextButton.styleFrom(
        padding: padding ?? EdgeInsets.symmetric(vertical: 8.h),
        minimumSize: Size.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      child: Text(
        text ?? 'Button',
        style: TextStyleHelper.instance.textStyle40
            .copyWith(color: textColor ?? appTheme.colorFFFF6B),
      ),
    );
  }

  Widget _buildBackButton() {
    return SizedBox(
      width: width ?? 40.h,
      height: height ?? 40.h,
      child: IconButton(
        onPressed: isEnabled ? onPressed : null,
        padding: padding ?? EdgeInsets.all(8.h),
        icon: iconPath != null
            ? CustomImageView(
                imagePath: iconPath!,
                height: 24.h,
                width: 24.h,
              )
            : Icon(
                Icons.arrow_back,
                size: 24.h,
                color: appTheme.blackCustom,
              ),
      ),
    );
  }
}

/// Enum for different button variants
enum CustomButtonVariant {
  /// Icon-only button with circular background
  iconButton,

  /// Text button with icon
  textWithIcon,

  /// Text-only button
  textOnly,

  /// Navigation back button
  backButton,
}
