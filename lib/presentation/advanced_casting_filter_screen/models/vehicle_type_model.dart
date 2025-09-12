import 'package:get/get.dart';
import '../../../core/app_export.dart';

class VehicleTypeModel {
  Rx<String>? name;
  Rx<bool>? isSelected;

  VehicleTypeModel({
    this.name,
    this.isSelected,
  }) {
    name = name ?? ''.obs;
    isSelected = isSelected ?? false.obs;
  }
}
