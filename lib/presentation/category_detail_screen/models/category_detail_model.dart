import 'package:get/get.dart';

class CategoryDetailModel {
  String? id;
  String? name;
  List<SubcategoryModel>? subcategory;

  CategoryDetailModel({
    this.id,
    this.name,
    this.subcategory,
  });

  factory CategoryDetailModel.fromJson(Map<String, dynamic> json) {
    return CategoryDetailModel(
      id: json['id'],
      name: json['name'],
      subcategory: json['subcategories'] != null  // Changed from 'subcategory' to 'subcategories'
          ? (json['subcategories'] as List)
              .map((e) => SubcategoryModel.fromJson(e))
              .toList()
          : null,
    );
  }
}

class SubcategoryModel {
  String? id;
  String? name;
  String? categoryId;
  List<ServiceGroupModel>? servicesGroup;
  RxBool isExpanded = false.obs;

  SubcategoryModel({
    this.id,
    this.name,
    this.categoryId,
    this.servicesGroup,
  });

  factory SubcategoryModel.fromJson(Map<String, dynamic> json) {
    return SubcategoryModel(
      id: json['id'],
      name: json['name'],
      categoryId: json['categoryId'],
      servicesGroup: json['serviceGroups'] != null  // Changed from 'servicesGroup' to 'serviceGroups'
          ? (json['serviceGroups'] as List)
              .map((e) => ServiceGroupModel.fromJson(e))
              .toList()
          : null,
    );
  }
}

class ServiceGroupModel {
  String? id;
  String? name;
  String? categoryId;
  String? subcategoryId;

  ServiceGroupModel({
    this.id,
    this.name,
    this.categoryId,
    this.subcategoryId,
  });

  factory ServiceGroupModel.fromJson(Map<String, dynamic> json) {
    return ServiceGroupModel(
      id: json['id'],
      name: json['name'],
      categoryId: json['categoryId'],
      subcategoryId: json['subcategoryId'],
    );
  }
}