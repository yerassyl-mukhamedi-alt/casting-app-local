import 'package:get/get.dart';
import '../../../core/app_export.dart';

class HomeModel {
  Rx<String> searchQuery = ''.obs;
  Rx<int> selectedCategoryIndex = 0.obs;
  Rx<bool> isLoading = false.obs;

  HomeModel();
}
