import 'package:get/get.dart';
import '../../../core/app_export.dart';

class ActorBrowseModel {
  Rx<String>? searchQuery;
  RxBool? isLoading;

  ActorBrowseModel({
    this.searchQuery,
    this.isLoading,
  });
}
