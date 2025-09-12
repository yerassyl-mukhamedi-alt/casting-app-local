import 'package:get/get.dart';
import '../controller/advanced_casting_filter_controller.dart';
import '../../../core/app_export.dart';

class AdvancedCastingFilterBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => AdvancedCastingFilterController());
  }
}
