import 'package:get/get.dart';
import '../../../core/app_export.dart';

class TransmissionTypeModel {
  Rx<String>? name;
  Rx<bool>? isSelected;

  TransmissionTypeModel({
    this.name,
    this.isSelected,
  });
}
