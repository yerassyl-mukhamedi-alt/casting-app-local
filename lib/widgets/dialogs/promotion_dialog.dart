import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/app_export.dart';
import '../../data/apiClient/api_client.dart';
import '../../core/localization/localization_service.dart';

class PromotionDialog extends StatefulWidget {
  final String serviceId;
  final VoidCallback? onSkip;
  final Function(bool promoted)? onComplete;

  const PromotionDialog({
    Key? key,
    required this.serviceId,
    this.onSkip,
    this.onComplete,
  }) : super(key: key);

  @override
  State<PromotionDialog> createState() => _PromotionDialogState();
}

class _PromotionDialogState extends State<PromotionDialog> {
  final ApiClient apiClient = Get.find<ApiClient>();
  List<dynamic> tariffs = [];
  int? selectedTariffId;
  bool isLoading = true;
  bool isPromoting = false;
  String error = '';

  @override
  void initState() {
    super.initState();
    _loadTariffs();
  }

  Future<void> _loadTariffs() async {
    try {
      final result = await apiClient.getPurchasedTariffs();
      if (result['success'] == true) {
        setState(() {
          tariffs = result['data'] ?? [];
          isLoading = false;
        });
      } else {
        setState(() {
          error = result['error'] ?? 'Failed to load tariffs';
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        error = 'Error loading tariffs';
        isLoading = false;
      });
    }
  }

  Future<void> _promoteService() async {
    if (selectedTariffId == null) {
      Get.snackbar(
        tr('error'),
        tr('please_select_tariff'),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    setState(() {
      isPromoting = true;
    });

    try {
      final result = await apiClient.promoteService(widget.serviceId, selectedTariffId!);
      if (result['success'] == true) {
        Get.back();
        Get.snackbar(
          tr('success'),
          result['message'] ?? tr('service_promoted'),
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: appTheme.greenCustom,
          colorText: Colors.white,
          duration: Duration(seconds: 3),
        );
        widget.onComplete?.call(true);
      } else {
        Get.snackbar(
          tr('error'),
          result['error'] ?? tr('promotion_failed'),
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        tr('error'),
        tr('promotion_error'),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      setState(() {
        isPromoting = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: appTheme.gray800,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.h),
      ),
      child: Container(
        padding: EdgeInsets.all(24.h),
        constraints: BoxConstraints(
          maxWidth: 400.h,
          maxHeight: 600.h,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              tr('promote_service_title'),
              style: TextStyle(
                color: Colors.white,
                fontSize: 20.fSize,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 8.h),
            Text(
              tr('promote_service_subtitle'),
              style: TextStyle(
                color: Colors.white.withOpacity(0.7),
                fontSize: 14.fSize,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 24.h),
            if (isLoading)
              Expanded(
                child: Center(
                  child: CircularProgressIndicator(
                    color: appTheme.colorFF8080,
                  ),
                ),
              )
            else if (error.isNotEmpty)
              Expanded(
                child: Center(
                  child: Text(
                    error,
                    style: TextStyle(
                      color: Colors.red,
                      fontSize: 14.fSize,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              )
            else if (tariffs.isEmpty)
              Expanded(
                child: Center(
                  child: Text(
                    tr('no_tariffs_available'),
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.7),
                      fontSize: 14.fSize,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              )
            else
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: tariffs.map((tariff) {
                      final isSelected = selectedTariffId == tariff['id'];
                      final totalDays = tariff['promoDays'] + tariff['extraDays'];
                      final totalLifts = tariff['dailyLifts'] * tariff['promoDays'];
                      
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedTariffId = tariff['id'];
                          });
                        },
                        child: Container(
                          margin: EdgeInsets.only(bottom: 12.h),
                          padding: EdgeInsets.all(16.h),
                          decoration: BoxDecoration(
                            color: isSelected 
                                ? appTheme.colorFF8080.withOpacity(0.2)
                                : Colors.white.withOpacity(0.05),
                            borderRadius: BorderRadius.circular(12.h),
                            border: Border.all(
                              color: isSelected 
                                  ? appTheme.colorFF8080 
                                  : Colors.white.withOpacity(0.1),
                              width: 2,
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    tariff['name'],
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 16.fSize,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  Text(
                                    '${tariff['price']} ${tr('currency')}',
                                    style: TextStyle(
                                      color: appTheme.colorFF8080,
                                      fontSize: 18.fSize,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 8.h),
                              Row(
                                children: [
                                  _buildFeature(
                                    icon: Icons.calendar_today,
                                    text: '$totalDays ${tr('days')}',
                                  ),
                                  SizedBox(width: 16.h),
                                  _buildFeature(
                                    icon: Icons.arrow_upward,
                                    text: '$totalLifts ${tr('lifts')}',
                                  ),
                                ],
                              ),
                              if (tariff['extraDays'] > 0) ...[
                                SizedBox(height: 4.h),
                                Text(
                                  '+${tariff['extraDays']} ${tr('bonus_days')}',
                                  style: TextStyle(
                                    color: appTheme.greenCustom,
                                    fontSize: 12.fSize,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                              if (tariff['promotionLevel'] >= 2) ...[
                                SizedBox(height: 8.h),
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 8.h,
                                    vertical: 4.h,
                                  ),
                                  decoration: BoxDecoration(
                                    color: tariff['promotionLevel'] == 3
                                        ? Colors.amber.withOpacity(0.2)
                                        : Colors.blue.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(4.h),
                                  ),
                                  child: Text(
                                    tariff['promotionLevel'] == 3 ? 'VIP' : 'PREMIUM',
                                    style: TextStyle(
                                      color: tariff['promotionLevel'] == 3
                                          ? Colors.amber
                                          : Colors.blue,
                                      fontSize: 10.fSize,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),
            SizedBox(height: 24.h),
            Row(
              children: [
                Expanded(
                  child: TextButton(
                    onPressed: isPromoting ? null : () {
                      Get.back();
                      widget.onSkip?.call();
                      widget.onComplete?.call(false);
                    },
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 12.h),
                    ),
                    child: Text(
                      tr('skip'),
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.7),
                        fontSize: 14.fSize,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 16.h),
                Expanded(
                  child: ElevatedButton(
                    onPressed: isPromoting || selectedTariffId == null 
                        ? null 
                        : _promoteService,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: appTheme.colorFF8080,
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(vertical: 12.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.h),
                      ),
                    ),
                    child: isPromoting
                        ? SizedBox(
                            height: 20.h,
                            width: 20.h,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                            ),
                          )
                        : Text(
                            tr('promote'),
                            style: TextStyle(
                              fontSize: 14.fSize,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeature({required IconData icon, required String text}) {
    return Row(
      children: [
        Icon(
          icon,
          size: 14.h,
          color: Colors.white.withOpacity(0.7),
        ),
        SizedBox(width: 4.h),
        Text(
          text,
          style: TextStyle(
            color: Colors.white.withOpacity(0.7),
            fontSize: 12.fSize,
          ),
        ),
      ],
    );
  }
}