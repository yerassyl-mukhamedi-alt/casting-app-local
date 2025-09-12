import 'package:flutter/material.dart';

import '../core/app_export.dart';
import './custom_image_view.dart';

/**
 * CustomDropdown is a reusable dropdown component that provides a consistent
 * interface for selecting options from a list. It supports customizable styling,
 * validation, and flexible item rendering.
 * 
 * @param items - List of dropdown items to display
 * @param selectedValue - Currently selected value
 * @param onChanged - Callback function triggered when selection changes
 * @param hint - Placeholder text shown when no item is selected
 * @param height - Height of the dropdown container
 * @param width - Width of the dropdown container
 * @param fontSize - Font size for the dropdown text
 * @param borderRadius - Border radius for the dropdown container
 * @param padding - Internal padding for the dropdown
 * @param isEnabled - Whether the dropdown is enabled for interaction
 * @param validator - Validation function for form validation
 * @param borderColor - Color of the dropdown border
 * @param backgroundColor - Background color of the dropdown
 * @param textColor - Color of the dropdown text
 * @param arrowSize - Size of the dropdown arrow icon
 */
class CustomDropdown<T> extends StatefulWidget {
  const CustomDropdown({
    Key? key,
    required this.items,
    this.selectedValue,
    required this.onChanged,
    this.hint,
    this.height,
    this.width,
    this.fontSize,
    this.borderRadius,
    this.padding,
    this.isEnabled,
    this.validator,
    this.borderColor,
    this.backgroundColor,
    this.textColor,
    this.arrowSize,
  }) : assert(items != null, 'Items list cannot be null'),
       super(key: key);

  final List<CustomDropdownItem<T>> items;
  final T? selectedValue;
  final Function(T?) onChanged;
  final String? hint;
  final double? height;
  final double? width;
  final double? fontSize;
  final double? borderRadius;
  final EdgeInsets? padding;
  final bool? isEnabled;
  final String? Function(T?)? validator;
  final Color? borderColor;
  final Color? backgroundColor;
  final Color? textColor;
  final double? arrowSize;

  @override
  State<CustomDropdown<T>> createState() => _CustomDropdownState<T>();
}

class _CustomDropdownState<T> extends State<CustomDropdown<T>> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: widget.height ?? 37.h,
      width: widget.width ?? double.infinity,
      decoration: BoxDecoration(
        color: widget.backgroundColor ?? appTheme.whiteCustom,
        border: Border.all(
          color: widget.borderColor ?? Color(0xFF808080),
          width: 1,
        ),
        borderRadius: BorderRadius.circular(widget.borderRadius ?? 8.h),
      ),
      child: DropdownButtonFormField<T>(
        value: widget.selectedValue,
        onChanged: widget.isEnabled ?? true ? widget.onChanged : null,
        validator: widget.validator,
        decoration: InputDecoration(
          contentPadding:
              widget.padding ?? EdgeInsets.symmetric(horizontal: 16.h),
          border: InputBorder.none,
          hintText: widget.hint ?? "Выбрать",
          hintStyle: TextStyleHelper.instance.bodyTextMontserrat
              .copyWith(color: widget.textColor ?? Color(0xFF808080)),
        ),
        style: TextStyleHelper.instance.bodyTextMontserrat
            .copyWith(color: widget.textColor ?? Color(0xFF808080)),
        icon: CustomImageView(
          imagePath: ImageConstant.imgArrowdown,
          height: widget.arrowSize ?? 8.h,
          width: widget.arrowSize ?? 16.h,
        ),
        iconSize: 0,
        isExpanded: true,
        dropdownColor: widget.backgroundColor ?? appTheme.whiteCustom,
        items: widget.items.isEmpty 
            ? []
            : widget.items.map((CustomDropdownItem<T> item) {
                return DropdownMenuItem<T>(
                  value: item.value,
                  child: Text(
                    item.text,
                    style: TextStyleHelper.instance.bodyTextMontserrat
                        .copyWith(color: widget.textColor ?? Color(0xFF808080)),
                  ),
                );
              }).toList(),
      ),
    );
  }
}

/// Item data model for custom dropdown
class CustomDropdownItem<T> {
  const CustomDropdownItem({
    required this.value,
    required this.text,
  });

  /// The value associated with this dropdown item
  final T value;

  /// The display text for this dropdown item
  final String text;
}
