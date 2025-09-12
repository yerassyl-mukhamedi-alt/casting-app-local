import 'package:get/get.dart';

class FavoriteItemModel {
  String? id;
  String? userId;
  String? serviceId;
  DateTime? createdAt;
  ServiceModel? service;

  FavoriteItemModel({
    this.id,
    this.userId,
    this.serviceId,
    this.createdAt,
    this.service,
  });

  factory FavoriteItemModel.fromJson(Map<String, dynamic> json) {
    return FavoriteItemModel(
      id: json['id'],
      userId: json['userId'],
      serviceId: json['serviceId'],
      createdAt: json['createdAt'] != null 
          ? DateTime.parse(json['createdAt']) 
          : null,
      service: json['service'] != null 
          ? ServiceModel.fromJson(json['service']) 
          : null,
    );
  }
}

class ServiceModel {
  String? id;
  String? title;
  String? description;
  int? price;
  String? imageUrl;
  int? views;
  String? regionId;
  String? cityId;
  String? categoryId;
  String? subcategoryId;
  String? serviceGroupId;
  String? userId;
  DateTime? createdAt;
  UserModel? user;
  CategoryModel? category;
  SubcategoryModel? subcategory;
  RxBool isFavorite = true.obs; // Always true for favorites page

  ServiceModel({
    this.id,
    this.title,
    this.description,
    this.price,
    this.imageUrl,
    this.views,
    this.regionId,
    this.cityId,
    this.categoryId,
    this.subcategoryId,
    this.serviceGroupId,
    this.userId,
    this.createdAt,
    this.user,
    this.category,
    this.subcategory,
  });

  factory ServiceModel.fromJson(Map<String, dynamic> json) {
    return ServiceModel(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      price: json['price'],
      imageUrl: json['imageUrl'],
      views: json['views'],
      regionId: json['regionId'],
      cityId: json['cityId'],
      categoryId: json['categoryId'],
      subcategoryId: json['subcategoryId'],
      serviceGroupId: json['serviceGroupId'],
      userId: json['userId'],
      createdAt: json['createdAt'] != null 
          ? DateTime.parse(json['createdAt']) 
          : null,
      user: json['user'] != null 
          ? UserModel.fromJson(json['user']) 
          : null,
      category: json['category'] != null 
          ? CategoryModel.fromJson(json['category']) 
          : null,
      subcategory: json['subcategory'] != null 
          ? SubcategoryModel.fromJson(json['subcategory']) 
          : null,
    );
  }
}

class UserModel {
  String? id;
  String? name;
  String? phone;
  String? avatar;
  bool? isOnline;

  UserModel({
    this.id,
    this.name,
    this.phone,
    this.avatar,
    this.isOnline,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      name: json['name'],
      phone: json['phone'],
      avatar: json['avatar'],
      isOnline: json['isOnline'],
    );
  }
}

class CategoryModel {
  String? id;
  String? name;

  CategoryModel({this.id, this.name});

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'],
      name: json['name'],
    );
  }
}

class SubcategoryModel {
  String? id;
  String? name;

  SubcategoryModel({this.id, this.name});

  factory SubcategoryModel.fromJson(Map<String, dynamic> json) {
    return SubcategoryModel(
      id: json['id'],
      name: json['name'],
    );
  }
}