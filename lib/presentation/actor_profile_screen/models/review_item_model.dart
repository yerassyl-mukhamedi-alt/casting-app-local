import 'package:get/get.dart';
import '../../../core/app_export.dart';

class ReviewItemModel {
  Rx<String>? reviewerName;
  Rx<String>? reviewerRole;
  Rx<String>? reviewText;
  Rx<int>? rating;
  Rx<String>? date;
  RxList<String>? images;

  ReviewItemModel({
    this.reviewerName,
    this.reviewerRole,
    this.reviewText,
    this.rating,
    this.date,
    this.images,
  });
}
