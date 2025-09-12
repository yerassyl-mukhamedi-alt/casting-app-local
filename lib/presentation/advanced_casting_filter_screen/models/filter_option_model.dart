import 'package:get/get.dart';
import '../../../core/app_export.dart';

class FilterOptionModel {
  Rx<String>? value;
  Rx<String>? text;

  FilterOptionModel({
    this.value,
    this.text,
  }) {
    value = value ?? ''.obs;
    text = text ?? ''.obs;
  }
}
