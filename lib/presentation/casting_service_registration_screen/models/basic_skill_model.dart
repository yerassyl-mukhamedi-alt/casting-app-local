import 'package:get/get.dart';
import '../../../core/app_export.dart';

class BasicSkillModel {
  Rx<String>? name;
  Rx<bool>? isSelected;

  BasicSkillModel({
    this.name,
    this.isSelected,
  });
}
