import 'package:flutter/material.dart';
import '../../../core/app_export.dart';
import '../models/category_detail_model.dart';

class ServiceGroupCardWidget extends StatelessWidget {
  final ServiceGroupModel serviceGroup;
  final VoidCallback? onTap;

  const ServiceGroupCardWidget({
    Key? key,
    required this.serviceGroup,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: appTheme.gray900,  // Removed opacity, now 100% opaque
          borderRadius: BorderRadius.circular(8.h),
          border: Border.all(
            color: appTheme.gray600,  // Removed opacity, now 100% opaque
            width: 1,
          ),
        ),
        child: Center(
          child: Padding(
            padding: EdgeInsets.all(12.h),
            child: Text(
              _getDisplayName(serviceGroup.name),
              style: TextStyleHelper.instance.body12Medium.copyWith(
                color: appTheme.whiteCustom,
                height: 1.2,
              ),
              textAlign: TextAlign.center,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
      ),
    );
  }

  String _getDisplayName(String? fullName) {
    if (fullName == null || fullName.isEmpty) return '';
    
    // Split by hyphen and take the last part to get the actual service name
    final parts = fullName.split('-');
    if (parts.length > 2) {
      return parts.last.trim();
    }
    return fullName;
  }
}