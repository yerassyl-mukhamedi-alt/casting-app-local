import 'package:get/get.dart';
import 'package:tween_s_application/presentation/main_page_screen/controller/main_page_controller.dart';

class MainPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => MainPageController());
  }
}