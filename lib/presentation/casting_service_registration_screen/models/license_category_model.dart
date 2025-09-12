import 'package:get/get.dart';
import '../../../core/app_export.dart';

class LicenseCategoryModel {
  Rx<String>? name;
  Rx<bool>? isSelected;

  LicenseCategoryModel({
    this.name,
    this.isSelected,
  });
}
