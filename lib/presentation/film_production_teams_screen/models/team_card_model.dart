import 'package:get/get.dart';
import '../../../core/app_export.dart';

class TeamCardModel {
  Rx<String>? id;
  Rx<String>? title;
  Rx<String>? category;
  Rx<bool>? isSelected;

  TeamCardModel({
    this.id,
    this.title,
    this.category,
    this.isSelected,
  });
}
