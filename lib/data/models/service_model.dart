import 'package:get/get.dart';

class ServiceModel {
  final String id;
  final String title;
  final String description;
  final String category;
  final double price;
  final double rating;
  final String imageUrl;
  final String location;
  final int reviewsCount;
  final bool isAvailable;

  ServiceModel({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.price,
    required this.rating,
    required this.imageUrl,
    required this.location,
    this.reviewsCount = 0,
    this.isAvailable = true,
  });

  factory ServiceModel.fromJson(Map<String, dynamic> json) {
    return ServiceModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      category: json['category'] ?? '',
      price: double.tryParse((json['price'] ?? 0).toString()) ?? 0.0,
      rating: double.tryParse((json['rating'] ?? 0).toString()) ?? 0.0,
      imageUrl: json['imageUrl'] ?? '',
      location: json['location'] ?? '',
      reviewsCount: json['reviewsCount'] ?? 0,
      isAvailable: json['isAvailable'] ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'category': category,
      'price': price,
      'rating': rating,
      'imageUrl': imageUrl,
      'location': location,
      'reviewsCount': reviewsCount,
      'isAvailable': isAvailable,
    };
  }
}