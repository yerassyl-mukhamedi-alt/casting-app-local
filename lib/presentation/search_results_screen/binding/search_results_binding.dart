import 'package:get/get.dart';
import 'package:tween_s_application/presentation/search_results_screen/controller/search_results_controller.dart';

class SearchResultsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SearchResultsController());
  }
}