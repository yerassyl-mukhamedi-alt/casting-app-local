import 'package:flutter/material.dart';

import '../../../core/app_export.dart';
import '../models/vehicle_type_model.dart';

class DrivingSkillsCheckboxWidget extends StatelessWidget {
  final VehicleTypeModel skill;
  final bool isSelected;
  final Function(bool?)? onChanged;

  DrivingSkillsCheckboxWidget({
    Key? key,
    required this.skill,
    required this.isSelected,
    this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      child: Row(
        children: [
          Expanded(
            child: Row(
              children: [
                GestureDetector(
                  onTap: () => onChanged?.call(!isSelected),
                  child: Container(
                    width: 20.h,
                    height: 20.h,
                    decoration: BoxDecoration(
                      color: isSelected
                          ? Color(0xFFf78d2e)
                          : appTheme.transparentCustom,
                      border: Border.all(
                        color: appTheme.colorFFF78D,
                        width: 1.h,
                      ),
                      borderRadius: BorderRadius.circular(2.h),
                    ),
                    child: isSelected
                        ? Icon(
                            Icons.check,
                            color: appTheme.whiteCustom,
                            size: 14.h,
                          )
                        : null,
                  ),
                ),
                SizedBox(width: 12.h),
                Text(
                  skill.name?.value ?? '',
                  style: TextStyleHelper.instance.body12,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
