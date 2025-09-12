import 'package:flutter/material.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_image_view.dart';
import '../models/service_selection_model.dart';

class ServiceCardWidget extends StatelessWidget {
  final ServiceModel service;
  final VoidCallback? onTap;

  ServiceCardWidget({
    Key? key,
    required this.service,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 77.h,
        width: 97.h,
        decoration: BoxDecoration(
          color: appTheme.colorFF3636,
          borderRadius: BorderRadius.circular(10.h),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomImageView(
              imagePath: service.iconPath?.value ?? '',
              height: 41.h,
              width: service.serviceType?.value == 'props'
                  ? 64.h
                  : service.serviceType?.value == 'locations'
                      ? 47.h
                      : service.serviceType?.value == 'animals'
                          ? 43.h
                          : service.serviceType?.value == 'casting'
                              ? 40.h
                              : service.serviceType?.value == 'specialists'
                                  ? 39.h
                                  : 38.h,
              fit: BoxFit.contain,
            ),
            SizedBox(height: 1.h),
            Text(
              service.name?.value ?? '',
              textAlign: TextAlign.center,
              style: TextStyleHelper.instance.body12MediumMontserrat.copyWith(
                  color: appTheme.whiteCustom,
                  height:
                      service.serviceType?.value == 'equipment' ? 0.92 : 1.25),
            ),
          ],
        ),
      ),
    );
  }
}
