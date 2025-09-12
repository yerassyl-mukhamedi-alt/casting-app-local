import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../core/app_export.dart';
import '../data/models/country_model.dart';

class CustomPhoneInput extends StatelessWidget {
  final TextEditingController controller;
  final CountryModel selectedCountry;
  final Function(CountryModel) onCountryChanged;
  final Function(String)? onChanged;
  final String placeholder;
  final double? width;
  final double? height;

  const CustomPhoneInput({
    Key? key,
    required this.controller,
    required this.selectedCountry,
    required this.onCountryChanged,
    this.onChanged,
    this.placeholder = 'Номер телефона',
    this.width,
    this.height,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width ?? double.infinity,
      height: height ?? 56.h,
      decoration: BoxDecoration(
        color: appTheme.whiteCustom,
        borderRadius: BorderRadius.circular(8.h),
        border: Border.all(
          color: appTheme.gray300,
          width: 1.h,
        ),
      ),
      child: Row(
        children: [
          // Country Code Dropdown
          _buildCountryDropdown(),
          // Divider
          Container(
            width: 1.h,
            height: 32.h,
            color: appTheme.gray300,
          ),
          // Phone Number Input
          Expanded(
            child: _buildPhoneInput(),
          ),
        ],
      ),
    );
  }

  Widget _buildCountryDropdown() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.h),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<CountryModel>(
          value: selectedCountry,
          icon: Icon(
            Icons.keyboard_arrow_down,
            color: appTheme.gray600,
            size: 20.adaptSize,
          ),
          items: CountryModel.getCountries().map((country) {
            return DropdownMenuItem<CountryModel>(
              value: country,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    country.flag,
                    style: TextStyle(fontSize: 16.fSize),
                  ),
                  SizedBox(width: 8.h),
                  Text(
                    country.dialCode,
                    style: TextStyleHelper.instance.body14.copyWith(
                      color: appTheme.blackCustom,
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
          onChanged: (CountryModel? newValue) {
            if (newValue != null) {
              onCountryChanged(newValue);
            }
          },
          dropdownColor: appTheme.whiteCustom,
          borderRadius: BorderRadius.circular(8.h),
        ),
      ),
    );
  }

  Widget _buildPhoneInput() {
    return TextFormField(
      controller: controller,
      keyboardType: TextInputType.phone,
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
        LengthLimitingTextInputFormatter(15),
      ],
      style: TextStyleHelper.instance.body14.copyWith(
        color: appTheme.blackCustom,
      ),
      decoration: InputDecoration(
        hintText: _getPlaceholderForCountry(),
        hintStyle: TextStyleHelper.instance.body14.copyWith(
          color: appTheme.gray600,
        ),
        border: InputBorder.none,
        contentPadding: EdgeInsets.symmetric(
          horizontal: 16.h,
          vertical: 16.v,
        ),
      ),
      onChanged: (value) {
        // Ensure the number starts with the correct prefix for the selected country
        String cleanValue = value.replaceAll(RegExp(r'[^\d]'), '');
        String expectedPrefix = _getExpectedPrefix();
        
        if (cleanValue.isNotEmpty && !cleanValue.startsWith(expectedPrefix)) {
          cleanValue = expectedPrefix + cleanValue;
          controller.text = cleanValue;
          controller.selection = TextSelection.fromPosition(
            TextPosition(offset: cleanValue.length),
          );
        }
        
        if (onChanged != null) {
          onChanged!(cleanValue);
        }
      },
    );
  }

  String _getPlaceholderForCountry() {
    switch (selectedCountry.code) {
      case 'KZ':
        return '7XXXXXXXXX';
      case 'UZ':
        return '998XXXXXXXX';
      case 'RU':
        return '7XXXXXXXXX';
      case 'KG':
        return '996XXXXXXXX';
      default:
        return 'XXXXXXXXXX';
    }
  }

  String _getExpectedPrefix() {
    switch (selectedCountry.code) {
      case 'KZ':
        return '7';
      case 'UZ':
        return '998';
      case 'RU':
        return '7';
      case 'KG':
        return '996';
      default:
        return '7';
    }
  }
}