import 'package:get/get.dart';
import '../../../core/app_export.dart';

class CategoryModel {
  Rx<String>? id;
  Rx<String>? title;
  Rx<String>? imagePath;

  CategoryModel({
    this.id,
    this.title,
    this.imagePath,
  });
}
