import 'package:flutter/material.dart';

import '../core/app_export.dart';

/**
 * CustomTextArea - A customizable textarea component with consistent styling
 * 
 * @param controller - TextEditingController for managing text input
 * @param hintText - Placeholder text displayed when field is empty
 * @param isRequired - Whether the field is required for validation
 * @param validator - Custom validation function
 * @param onChanged - Callback function triggered when text changes
 * @param enabled - Whether the textarea is enabled for input
 * @param maxLines - Maximum number of lines for the textarea
 * @param minLines - Minimum number of lines for the textarea
 * @param semanticLabel - Accessibility label for screen readers
 * @param key - Widget key for identification
 */
class CustomTextArea extends StatelessWidget {
  const CustomTextArea({
    Key? key,
    this.controller,
    this.hintText,
    this.isRequired,
    this.validator,
    this.onChanged,
    this.enabled,
    this.maxLines,
    this.minLines,
    this.semanticLabel,
  }) : super(key: key);

  /// Controller for managing the text input
  final TextEditingController? controller;

  /// Placeholder text shown when the field is empty
  final String? hintText;

  /// Whether the field is required for validation
  final bool? isRequired;

  /// Custom validation function
  final String? Function(String?)? validator;

  /// Callback function triggered when text changes
  final void Function(String)? onChanged;

  /// Whether the textarea is enabled for input
  final bool? enabled;

  /// Maximum number of lines for the textarea
  final int? maxLines;

  /// Minimum number of lines for the textarea
  final int? minLines;

  /// Accessibility label for screen readers
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    return Container(
      child: TextFormField(
        controller: controller,
        enabled: enabled ?? true,
        maxLines: maxLines ?? 3,
        minLines: minLines ?? 1,
        onChanged: onChanged,
        validator: validator ?? (isRequired == true ? _defaultValidator : null),
        style: TextStyleHelper.instance.body12Medium
            .copyWith(color: appTheme.colorFF6B72),
        decoration: InputDecoration(
          hintText: hintText ?? "Расскажите о себе",
          hintStyle: TextStyleHelper.instance.body12Medium
              .copyWith(color: appTheme.colorFF6B72),
          filled: true,
          fillColor: appTheme.whiteCustom,
          contentPadding: EdgeInsets.symmetric(
            horizontal: 12.h,
            vertical: 8.h,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.h),
            borderSide: BorderSide(
              // Modified: Removed const keyword for dynamic color reference
              color: appTheme.colorFF6B72,
              width: 1.0,
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.h),
            borderSide: BorderSide(
              // Modified: Removed const keyword for dynamic color reference
              color: appTheme.colorFF6B72,
              width: 1.0,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.h),
            borderSide: BorderSide(
              // Modified: Removed const keyword for dynamic color reference
              color: appTheme.colorFF6B72,
              width: 1.0,
            ),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.h),
            borderSide: BorderSide(
              // Modified: Removed const keyword for dynamic color reference
              color: appTheme.redCustom,
              width: 1.0,
            ),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.h),
            borderSide: BorderSide(
              // Modified: Removed const keyword for dynamic color reference
              color: appTheme.redCustom,
              width: 1.0,
            ),
          ),
        ),
      ),
    );
  }

  String? _defaultValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'This field is required';
    }
    return null;
  }
}
