import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

import '../core/app_export.dart';
import './custom_image_view.dart';

/**
 * CustomInputField - A flexible input field component that supports text inputs, file selection, and checkboxes
 * 
 * @param inputType - Type of input field (text, file, checkbox)
 * @param placeholder - Placeholder text for the input
 * @param width - Width of the input field
 * @param height - Height of the input field
 * @param controller - TextEditingController for text inputs
 * @param onChanged - Callback when input value changes
 * @param onFileSelected - Callback when files are selected
 * @param suffixIcon - Optional suffix icon path
 * @param onSuffixIconTap - Callback for suffix icon tap
 * @param enabled - Whether the input is enabled
 * @param validator - Validation function for form inputs
 * @param checkboxValue - Value for checkbox type
 * @param onCheckboxChanged - Callback for checkbox changes
 * @param isRequired - Whether the field is required
 * @param borderColor - Border color of the input
 * @param backgroundColor - Background color of the input
 * @param textStyle - Text style for the input
 * @param placeholderStyle - Style for placeholder text
 */
class CustomInputField extends StatefulWidget {
  const CustomInputField({
    Key? key,
    this.inputType = CustomInputType.text,
    this.placeholder,
    this.width,
    this.height,
    this.controller,
    this.onChanged,
    this.onFileSelected,
    this.suffixIcon,
    this.onSuffixIconTap,
    this.enabled = true,
    this.validator,
    this.checkboxValue = false,
    this.onCheckboxChanged,
    this.isRequired = false,
    this.borderColor,
    this.backgroundColor,
    this.textStyle,
    this.placeholderStyle,
  }) : super(key: key);

  final CustomInputType inputType;
  final String? placeholder;
  final double? width;
  final double? height;
  final TextEditingController? controller;
  final Function(String)? onChanged;
  final Function(List<PlatformFile>)? onFileSelected;
  final String? suffixIcon;
  final VoidCallback? onSuffixIconTap;
  final bool enabled;
  final String? Function(String?)? validator;
  final bool checkboxValue;
  final Function(bool?)? onCheckboxChanged;
  final bool isRequired;
  final Color? borderColor;
  final Color? backgroundColor;
  final TextStyle? textStyle;
  final TextStyle? placeholderStyle;

  @override
  State<CustomInputField> createState() => _CustomInputFieldState();
}

class _CustomInputFieldState extends State<CustomInputField> {
  List<PlatformFile>? selectedFiles;

  @override
  Widget build(BuildContext context) {
    switch (widget.inputType) {
      case CustomInputType.text:
        return _buildTextInput();
      case CustomInputType.file:
        return _buildFileInput();
      case CustomInputType.checkbox:
        return _buildCheckbox();
    }
  }

  Widget _buildTextInput() {
    return Container(
      width: widget.width ?? 360.h,
      height: widget.height ?? 44.h,
      child: Stack(
        children: [
          TextFormField(
            controller: widget.controller,
            enabled: widget.enabled,
            validator: widget.validator,
            onChanged: widget.onChanged,
            style:
                widget.textStyle ?? TextStyleHelper.instance.body14Montserrat,
            decoration: InputDecoration(
              hintText: widget.placeholder ?? '',
              hintStyle: widget.placeholderStyle ??
                  TextStyleHelper.instance.body14
                      .copyWith(color: appTheme.colorFF9CA3),
              filled: true,
              fillColor: widget.backgroundColor ?? appTheme.whiteCustom,
              contentPadding: EdgeInsets.symmetric(
                horizontal: 24.h,
                vertical: 12.h,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(11.h),
                borderSide: BorderSide(
                  color: widget.borderColor ?? Color(0xFFE4E7E9),
                  width: 1.h,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(11.h),
                borderSide: BorderSide(
                  color: widget.borderColor ?? Color(0xFFE4E7E9),
                  width: 1.h,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(11.h),
                borderSide: BorderSide(
                  color: appTheme.colorFFEA58,
                  width: 2.h,
                ),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(11.h),
                borderSide: BorderSide(
                  color: appTheme.redCustom,
                  width: 1.h,
                ),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(11.h),
                borderSide: BorderSide(
                  color: appTheme.redCustom,
                  width: 2.h,
                ),
              ),
              suffixIcon: widget.suffixIcon != null
                  ? Padding(
                      padding: EdgeInsets.only(right: 12.h),
                      child: IconButton(
                        icon: CustomImageView(
                          imagePath: widget.suffixIcon!,
                          height: 20.h,
                          width: 20.h,
                        ),
                        onPressed: widget.onSuffixIconTap,
                      ),
                    )
                  : null,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFileInput() {
    return GestureDetector(
      onTap: widget.enabled ? _pickFiles : null,
      child: Container(
        width: widget.width,
        height: widget.height ?? 37.h,
        decoration: BoxDecoration(
          color: widget.backgroundColor ?? appTheme.whiteCustom,
          border: Border.all(
            color: widget.borderColor ?? Color(0xFF6B7280),
            width: 1.h,
          ),
          borderRadius: BorderRadius.circular(8.h),
        ),
        padding: EdgeInsets.symmetric(horizontal: 12.h),
        child: Row(
          children: [
            Expanded(
              child: Text(
                selectedFiles != null && selectedFiles!.isNotEmpty
                    ? '${selectedFiles!.length} файл(ов) выбрано'
                    : widget.placeholder ?? 'Добавьте фото',
                style: widget.textStyle ??
                    TextStyleHelper.instance.body12Medium
                        .copyWith(color: appTheme.colorFF6B72),
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 8.h, vertical: 4.h),
              decoration: BoxDecoration(
                color: appTheme.colorFFF3F4,
                borderRadius: BorderRadius.circular(4.h),
              ),
              child: Text(
                'Выбрать',
                style: TextStyleHelper.instance.body12
                    .copyWith(color: appTheme.colorFF3741),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCheckbox() {
    return SizedBox(
      width: widget.width ?? 13.h,
      height: widget.height ?? 13.h,
      child: Checkbox(
        value: widget.checkboxValue,
        onChanged: widget.enabled ? widget.onCheckboxChanged : null,
        activeColor: appTheme.colorFF8181,
        checkColor: appTheme.whiteCustom,
        side: BorderSide(
          color: widget.borderColor ?? Color(0xFF818181),
          width: 1.h,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(3.h),
        ),
        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
        visualDensity: VisualDensity.compact,
      ),
    );
  }

  Future<void> _pickFiles() async {
    try {
      // Request storage permission
      PermissionStatus permission = await Permission.storage.request();
      
      // For Android 13+ (API 33+), use photos permission
      if (permission.isDenied) {
        permission = await Permission.photos.request();
      }
      
      if (permission.isGranted || permission.isLimited) {
        // Show bottom sheet to choose between camera and gallery
        await _showImageSourceDialog();
      } else if (permission.isPermanentlyDenied) {
        // Show dialog to open app settings
        _showPermissionDeniedDialog();
      } else {
        debugPrint('Storage permission denied');
      }
    } catch (e) {
      debugPrint('Error requesting permission: $e');
    }
  }

  Future<void> _showImageSourceDialog() async {
    await showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.h)),
      ),
      builder: (context) => Container(
        padding: EdgeInsets.all(20.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40.h,
              height: 4.h,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2.h),
              ),
            ),
            SizedBox(height: 20.h),
            Text(
              'Выберите источник',
              style: TextStyleHelper.instance.title18Bold.copyWith(
                color: Colors.black87,
              ),
            ),
            SizedBox(height: 20.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildSourceOption(
                  icon: Icons.camera_alt,
                  label: 'Камера',
                  onTap: () {
                    Navigator.pop(context);
                    _pickFromCamera();
                  },
                ),
                _buildSourceOption(
                  icon: Icons.photo_library,
                  label: 'Галерея',
                  onTap: () {
                    Navigator.pop(context);
                    _pickFromGallery();
                  },
                ),
              ],
            ),
            SizedBox(height: 20.h),
          ],
        ),
      ),
    );
  }

  Widget _buildSourceOption({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 100.h,
        padding: EdgeInsets.symmetric(vertical: 20.h),
        decoration: BoxDecoration(
          color: appTheme.colorFF8080.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12.h),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              size: 30.h,
              color: appTheme.colorFF8080,
            ),
            SizedBox(height: 8.h),
            Text(
              label,
              style: TextStyleHelper.instance.body12Medium.copyWith(
                color: appTheme.colorFF8080,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _pickFromCamera() async {
    try {
      PermissionStatus cameraPermission = await Permission.camera.request();
      
      if (cameraPermission.isGranted) {
        FilePickerResult? result = await FilePicker.platform.pickFiles(
          type: FileType.image,
          allowMultiple: false,
        );

        if (result != null && result.files.isNotEmpty) {
          setState(() {
            selectedFiles = result.files;
          });
          widget.onFileSelected?.call(result.files);
        }
      } else {
        debugPrint('Camera permission denied');
      }
    } catch (e) {
      debugPrint('Error picking from camera: $e');
    }
  }

  Future<void> _pickFromGallery() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.image,
        allowMultiple: true,
      );

      if (result != null && result.files.isNotEmpty) {
        setState(() {
          selectedFiles = result.files;
        });
        widget.onFileSelected?.call(result.files);
      }
    } catch (e) {
      debugPrint('Error picking from gallery: $e');
    }
  }

  void _showPermissionDeniedDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Разрешение отклонено'),
        content: Text(
          'Для выбора фотографий необходимо разрешение доступа к хранилищу. Пожалуйста, включите его в настройках приложения.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Отмена'),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(context);
              await openAppSettings();
            },
            child: Text('Настройки'),
          ),
        ],
      ),
    );
  }
}

enum CustomInputType {
  text,
  file,
  checkbox,
}
