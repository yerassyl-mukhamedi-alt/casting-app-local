import 'package:flutter/material.dart';

import '../../../core/app_export.dart';
import '../models/team_card_model.dart';

class TeamCardWidget extends StatelessWidget {
  final TeamCardModel team;
  final VoidCallback? onTap;

  TeamCardWidget({
    Key? key,
    required this.team,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 104.h,
        decoration: BoxDecoration(
          color: appTheme.colorFF3636,
          borderRadius: BorderRadius.circular(15.h),
        ),
        child: Center(
          child: Padding(
            padding: EdgeInsets.all(16.h),
            child: Text(
              team.title?.value ?? '',
              style:
                  TextStyleHelper.instance.label11Bold.copyWith(height: 1.09),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    );
  }
}
