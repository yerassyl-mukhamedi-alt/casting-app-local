import 'package:get/get.dart';
import '../controller/service_selection_controller.dart';
import '../../../core/app_export.dart';

class ServiceSelectionBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ServiceSelectionController());
  }
}
