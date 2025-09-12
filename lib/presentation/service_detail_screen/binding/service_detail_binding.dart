import 'package:get/get.dart';
import '../controller/service_detail_controller.dart';

class ServiceDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ServiceDetailController());
  }
}