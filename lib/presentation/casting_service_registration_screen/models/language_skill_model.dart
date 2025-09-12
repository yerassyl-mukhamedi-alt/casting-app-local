import 'package:get/get.dart';
import '../../../core/app_export.dart';

class LanguageSkillModel {
  Rx<String>? name;
  Rx<bool>? isSelected;

  LanguageSkillModel({
    this.name,
    this.isSelected,
  });
}
