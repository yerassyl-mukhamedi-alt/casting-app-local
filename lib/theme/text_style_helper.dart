import 'package:flutter/material.dart';
import '../core/app_export.dart';

/// A helper class for managing text styles in the application
class TextStyleHelper {
  static TextStyleHelper? _instance;

  TextStyleHelper._();

  static TextStyleHelper get instance {
    _instance ??= TextStyleHelper._();
    return _instance!;
  }

  // Headline Styles
  // Medium-large text styles for section headers

  TextStyle get headline32SemiBold => TextStyle(
        fontSize: 32.fSize,
        fontWeight: FontWeight.w600,
        color: appTheme.whiteCustom,
      );

  TextStyle get headline24Bold => TextStyle(
        fontSize: 24.fSize,
        fontWeight: FontWeight.bold,
        color: appTheme.colorFF1118,
      );

  TextStyle get headline24Bold2 => TextStyle(
        fontSize: 24.fSize,
        fontWeight: FontWeight.w700,
        color: appTheme.whiteCustom,
      );

  TextStyle get headline24SemiBoldMontserratAlternates => TextStyle(
        fontSize: 24.fSize,
        fontWeight: FontWeight.w600,
        fontFamily: 'Montserrat Alternates',
        color: appTheme.whiteCustom,
      );

  TextStyle get headline24SemiBoldMontserrat => TextStyle(
        fontSize: 24.fSize,
        fontWeight: FontWeight.w600,
        fontFamily: 'Montserrat',
        color: appTheme.whiteCustom,
      );

  // Title Styles
  // Medium text styles for titles and subtitles

  TextStyle get title20Medium => TextStyle(
        fontSize: 20.fSize,
        fontWeight: FontWeight.w500,
        color: appTheme.colorFF1118,
      );

  TextStyle get title20Bold => TextStyle(
        fontSize: 20.fSize,
        fontWeight: FontWeight.bold,
        color: appTheme.whiteCustom,
      );

  TextStyle get title20SemiBold => TextStyle(
        fontSize: 20.fSize,
        fontWeight: FontWeight.w600,
        color: appTheme.whiteCustom,
      );

  TextStyle get title20RegularRoboto => TextStyle(
        fontSize: 20.fSize,
        fontWeight: FontWeight.w400,
        fontFamily: 'Roboto',
      );

  TextStyle get title20SemiBoldMontserrat => TextStyle(
        fontSize: 20.fSize,
        fontWeight: FontWeight.w600,
        fontFamily: 'Montserrat',
        color: appTheme.whiteCustom,
      );

  TextStyle get title20Bold2 => TextStyle(
        fontSize: 20.fSize,
        fontWeight: FontWeight.w700,
        color: appTheme.whiteCustom,
      );

  TextStyle get title18Bold => TextStyle(
        fontSize: 18.fSize,
        fontWeight: FontWeight.w700,
        color: appTheme.whiteCustom,
      );

  TextStyle get title18SemiBold => TextStyle(
        fontSize: 18.fSize,
        fontWeight: FontWeight.w600,
        color: appTheme.whiteCustom,
      );

  TextStyle get title16Medium => TextStyle(
        fontSize: 16.fSize,
        fontWeight: FontWeight.w500,
        color: appTheme.colorFF8181,
      );

  // Body Styles
  // Standard text styles for body content

  TextStyle get body14Bold => TextStyle(
        fontSize: 14.fSize,
        fontWeight: FontWeight.w700,
        color: appTheme.colorFF1F1F,
      );

  TextStyle get body14Medium => TextStyle(
        fontSize: 14.fSize,
        fontWeight: FontWeight.w500,
        color: appTheme.whiteCustom,
      );

  TextStyle get body14Bold2 => TextStyle(
        fontSize: 14.fSize,
        fontWeight: FontWeight.bold,
        color: appTheme.colorFF1118,
      );

  TextStyle get body14 => TextStyle(
        fontSize: 14.fSize,
        color: appTheme.colorFF8080,
      );

  TextStyle get body14SemiBold => TextStyle(
        fontSize: 14.fSize,
        fontWeight: FontWeight.w600,
        color: appTheme.colorFF8080,
      );

  TextStyle get body14SemiBoldMontserratAlternates => TextStyle(
        fontSize: 14.fSize,
        fontWeight: FontWeight.w600,
        fontFamily: 'Montserrat Alternates',
        color: appTheme.whiteCustom,
      );

  TextStyle get body14SemiBoldMontserrat => TextStyle(
        fontSize: 14.fSize,
        fontWeight: FontWeight.w600,
        fontFamily: 'Montserrat',
      );

  TextStyle get body14Montserrat => TextStyle(
        fontSize: 14.fSize,
        fontFamily: 'Montserrat',
        color: appTheme.colorFF3741,
      );

  TextStyle get body13Regular => TextStyle(
        fontSize: 13.fSize,
        fontWeight: FontWeight.w400,
        color: appTheme.colorFF8080,
      );

  TextStyle get body12Bold => TextStyle(
        fontSize: 12.fSize,
        fontWeight: FontWeight.w700,
        color: appTheme.whiteCustom,
      );

  TextStyle get body12Bold2 => TextStyle(
        fontSize: 12.fSize,
        fontWeight: FontWeight.bold,
        color: appTheme.colorFFFF7A,
      );

  TextStyle get body12Medium => TextStyle(
        fontSize: 12.fSize,
        fontWeight: FontWeight.w500,
        color: appTheme.colorFF1118,
      );

  TextStyle get body12 => TextStyle(
        fontSize: 12.fSize,
        color: appTheme.whiteCustom,
      );

  TextStyle get body12SemiBold => TextStyle(
        fontSize: 12.fSize,
        fontWeight: FontWeight.w600,
        color: appTheme.whiteCustom,
      );

  TextStyle get body12SemiBoldMontserrat => TextStyle(
        fontSize: 12.fSize,
        fontWeight: FontWeight.w600,
        fontFamily: 'Montserrat',
      );

  TextStyle get body12Regular => TextStyle(
        fontSize: 12.fSize,
        fontWeight: FontWeight.w400,
        color: appTheme.whiteCustom,
      );

  TextStyle get body12MediumMontserrat => TextStyle(
        fontSize: 12.fSize,
        fontWeight: FontWeight.w500,
        fontFamily: 'Montserrat',
      );

  // Label Styles
  // Small text styles for labels, captions, and hints

  TextStyle get label11Bold => TextStyle(
        fontSize: 11.fSize,
        fontWeight: FontWeight.bold,
        color: appTheme.whiteCustom,
      );

  TextStyle get label10Medium => TextStyle(
        fontSize: 10.fSize,
        fontWeight: FontWeight.w500,
        color: appTheme.colorFF1F1F,
      );

  TextStyle get label10Regular => TextStyle(
        fontSize: 10.fSize,
        fontWeight: FontWeight.w400,
        color: appTheme.colorFF8080,
      );

  TextStyle get label10 => TextStyle(
        fontSize: 10.fSize,
        color: appTheme.colorFF8080,
      );

  TextStyle get label10Bold => TextStyle(
        fontSize: 10.fSize,
        fontWeight: FontWeight.w700,
        color: appTheme.whiteCustom,
      );

  TextStyle get label9Medium => TextStyle(
        fontSize: 9.fSize,
        fontWeight: FontWeight.w500,
        color: appTheme.whiteCustom,
      );

  TextStyle get label9 => TextStyle(
        fontSize: 9.fSize,
        color: appTheme.whiteCustom,
      );

  TextStyle get label9MediumMontserrat => TextStyle(
        fontSize: 9.fSize,
        fontWeight: FontWeight.w500,
        fontFamily: 'Montserrat',
        color: appTheme.whiteCustom,
      );

  // Other Styles
  // Miscellaneous text styles without specified font size

  TextStyle get bodyTextMontserrat => TextStyle(
        fontFamily: 'Montserrat',
      );

  TextStyle get textStyle40 => TextStyle();

  TextStyle get bodyTextSemiBoldMontserratAlternates => TextStyle(
        fontWeight: FontWeight.w600,
        fontFamily: 'Montserrat Alternates',
      );
}
