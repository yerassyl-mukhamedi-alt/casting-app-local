import 'package:flutter/material.dart';

import '../core/app_export.dart';

/**
 * A customizable form section widget with a title and multiple input fields.
 * 
 * This widget creates a form section with a title and a list of input fields.
 * It supports different input types (text, email, phone) and provides
 * consistent styling across all fields.
 * 
 * @param title - The section title text
 * @param inputFields - List of input field configurations
 * @param isRequired - Whether to show asterisk for required fields
 * @param titleStyle - Custom text style for the title
 * @param inputSpacing - Spacing between input fields
 */
class CustomFormSection extends StatelessWidget {
  const CustomFormSection({
    Key? key,
    required this.title,
    required this.inputFields,
    this.isRequired,
    this.titleStyle,
    this.inputSpacing,
  }) : super(key: key);

  /// The section title text
  final String title;

  /// List of input field configurations
  final List<CustomFormInput> inputFields;

  /// Whether to show asterisk for required fields
  final bool? isRequired;

  /// Custom text style for the title
  final TextStyle? titleStyle;

  /// Spacing between input fields
  final double? inputSpacing;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          isRequired == true ? '$title*' : title,
          style: titleStyle ?? TextStyleHelper.instance.title20SemiBold,
        ),
        SizedBox(height: 16.h),
        Column(
          children: List.generate(
            inputFields.length,
            (index) => Column(
              children: [
                _buildInputField(inputFields[index]),
                if (index < inputFields.length - 1)
                  SizedBox(height: inputSpacing ?? 12.h),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildInputField(CustomFormInput input) {
    return Container(
      height: 37.h,
      decoration: BoxDecoration(
        color: appTheme.whiteCustom,
        border: Border.all(color: appTheme.grey500),
        borderRadius: BorderRadius.circular(8.h),
      ),
      child: TextFormField(
        controller: input.controller,
        keyboardType: input.keyboardType,
        decoration: InputDecoration(
          hintText: input.placeholder,
          hintStyle: TextStyleHelper.instance.body12Medium
              .copyWith(color: appTheme.grey500),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(
            horizontal: 12.h,
            vertical: 8.h,
          ),
        ),
        style: TextStyleHelper.instance.body12Medium
            .copyWith(color: appTheme.grey500),
        onChanged: input.onChanged,
        validator: input.validator,
      ),
    );
  }
}

/// Data model for form input configuration
class CustomFormInput {
  CustomFormInput({
    required this.placeholder,
    this.controller,
    this.keyboardType,
    this.onChanged,
    this.validator,
  });

  /// Placeholder text for the input field
  final String placeholder;

  /// Text editing controller for the input
  final TextEditingController? controller;

  /// Keyboard type for the input
  final TextInputType? keyboardType;

  /// Callback function when input value changes
  final Function(String)? onChanged;

  /// Validation function for the input
  final String? Function(String?)? validator;
}
