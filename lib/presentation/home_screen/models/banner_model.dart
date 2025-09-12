import '../../../core/app_export.dart';

class BannerModel {
  Rx<int>? id;
  Rx<String>? title;
  Rx<String>? description;
  Rx<String>? imageUrl;
  Rx<String>? link;
  Rx<int>? order;

  BannerModel({
    int? id,
    String? title,
    String? description,
    String? imageUrl,
    String? link,
    int? order,
  }) {
    this.id = Rx(id ?? 0);
    this.title = Rx(title ?? '');
    this.description = Rx(description ?? '');
    this.imageUrl = Rx(imageUrl ?? '');
    this.link = Rx(link ?? '');
    this.order = Rx(order ?? 0);
  }

  factory BannerModel.fromJson(Map<String, dynamic> json) {
    return BannerModel(
      id: json['id'] as int?,
      title: json['title'] as String?,
      description: json['description'] as String?,
      imageUrl: json['imageUrl'] as String?,
      link: json['link'] as String?,
      order: json['order'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id?.value,
      'title': title?.value,
      'description': description?.value,
      'imageUrl': imageUrl?.value,
      'link': link?.value,
      'order': order?.value,
    };
  }
}