import 'package:flutter/material.dart';
import '../core/app_export.dart';
import '../core/utils/pref_utils.dart';

LightCodeColors get appTheme => ThemeHelper().themeColor();
ThemeData get theme => ThemeHelper().themeData();

/// Helper class for managing themes and colors.

// ignore_for_file: must_be_immutable
class ThemeHelper {
  // The current app theme
  var _appTheme = PrefUtils().getThemeData();

  // A map of custom color themes supported by the app
  Map<String, LightCodeColors> _supportedCustomColor = {
    'lightCode': LightCodeColors()
  };

  // A map of color schemes supported by the app
  Map<String, ColorScheme> _supportedColorScheme = {
    'lightCode': ColorSchemes.lightCodeColorScheme
  };

  /// Returns the lightCode colors for the current theme.
  LightCodeColors _getThemeColors() {
    return _supportedCustomColor[_appTheme] ?? LightCodeColors();
  }

  /// Returns the current theme data.
  ThemeData _getThemeData() {
    var colorScheme =
        _supportedColorScheme[_appTheme] ?? ColorSchemes.lightCodeColorScheme;
    return ThemeData(
      visualDensity: VisualDensity.standard,
      colorScheme: colorScheme,
      textTheme: TextTheme(
        displayLarge: TextStyle(overflow: TextOverflow.ellipsis),
        displayMedium: TextStyle(overflow: TextOverflow.ellipsis),
        displaySmall: TextStyle(overflow: TextOverflow.ellipsis),
        headlineLarge: TextStyle(overflow: TextOverflow.ellipsis),
        headlineMedium: TextStyle(overflow: TextOverflow.ellipsis),
        headlineSmall: TextStyle(overflow: TextOverflow.ellipsis),
        titleLarge: TextStyle(overflow: TextOverflow.ellipsis),
        titleMedium: TextStyle(overflow: TextOverflow.ellipsis),
        titleSmall: TextStyle(overflow: TextOverflow.ellipsis),
        bodyLarge: TextStyle(overflow: TextOverflow.ellipsis),
        bodyMedium: TextStyle(overflow: TextOverflow.ellipsis),
        bodySmall: TextStyle(overflow: TextOverflow.ellipsis),
        labelLarge: TextStyle(overflow: TextOverflow.ellipsis),
        labelMedium: TextStyle(overflow: TextOverflow.ellipsis),
        labelSmall: TextStyle(overflow: TextOverflow.ellipsis),
      ),
    );
  }

  /// Returns the lightCode colors for the current theme.
  LightCodeColors themeColor() => _getThemeColors();

  /// Returns the current theme data.
  ThemeData themeData() => _getThemeData();
}

class ColorSchemes {
  static final lightCodeColorScheme = ColorScheme.light();
}

class LightCodeColors {
  // App Colors
  Color get black => Color(0xFF1E1E1E);
  Color get white => Color(0xFFFFFFFF);
  Color get red600 => Color(0xFFDC2626);
  Color get gray800 => Color(0xFF1F2937);
  Color get gray500 => Color(0xFF6B7280);
  Color get gray700 => Color(0xFF374151);
  Color get gray900 => Color(0xFF111827);
  Color get gray200 => Color(0xFFE5E7EB);
  Color get gray400 => Color(0xFF9CA3AF);
  Color get gray300 => Color(0xFFD1D5DB);
  Color get gray600 => Color(0xFF4B5563);

  // Additional Colors
  Color get whiteCustom => Colors.white;
  Color get blackCustom => Colors.black;
  Color get transparentCustom => Colors.transparent;
  Color get redCustom => Colors.red;
  Color get greenCustom => Colors.green;
  Color get greyCustom => Colors.grey;
  Color get colorFF8080 => Color(0xFF808080);
  Color get colorFFE5E5 => Color(0xFFE5E5E5);
  Color get colorFF1F1F => Color(0xFF1F1F1F);
  Color get colorFFFF6B => Color(0xFFFF6B35);
  Color get colorFFFF7A => Color(0xFFFF7A00);
  Color get colorFFD1D5 => Color(0xFFD1D5DB);
  Color get colorFF1118 => Color(0xFF111827);
  Color get colorFFE5E7 => Color(0xFFE5E7EB);
  Color get colorFF6B72 => Color(0xFF6B7280);
  Color get colorFF4B55 => Color(0xFF4B5563);
  Color get colorFF8181 => Color(0xFF818181);
  Color get colorFFE6E6 => Color(0xFFE6E6E6);
  Color get colorFF1314 => Color(0xFF131416);
  Color get colorFFF68D => Color(0xFFF68D2E);
  Color get colorFFF78D => Color(0xFFF78D2E);
  Color get colorFFF78D2 => Color(0xFFF78D2E);
  Color get colorFFFF52 => Color(0xFFFF5252);
  Color get colorFF3636 => Color(0xFF363636);
  Color get colorFF4040 => Color(0xFF404040);
  Color get colorFF1A1A => Color(0xFF1A1A1A);
  Color get colorFFE0E0 => Color(0xFFE0E0E0);
  Color get colorFFFFEB => Color(0xFFFFEBEE);
  Color get colorFF7B7B => Color(0xFF7B7B7B);
  Color get colorFF0000 => Color(0xFF000000);
  Color get colorFFDC26 => Color(0xFFDC2626);
  Color get colorFFFF98 => Color(0xFFFF9800);
  Color get colorFF1616 => Color(0xFF161616);
  Color get colorFF3741 => Color(0xFF374151);
  Color get colorFF9CA3 => Color(0xFF9CA3AF);
  Color get colorFFE4E7 => Color(0xFFE4E7E9);
  Color get colorFFEA58 => Color(0xFFEA580C);
  Color get colorFFF3F4 => Color(0xFFF3F4F6);

  // Color Shades - Each shade has its own dedicated constant
  Color get grey500 => Colors.grey.shade500;
  Color get grey200 => Colors.grey.shade200;
  Color get grey100 => Colors.grey.shade100;
}
