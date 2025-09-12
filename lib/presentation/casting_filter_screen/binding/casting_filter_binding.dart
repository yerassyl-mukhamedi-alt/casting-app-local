import 'package:get/get.dart';
import '../controller/casting_filter_controller.dart';
import '../../../core/app_export.dart';

class CastingFilterBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CastingFilterController>(
      () => CastingFilterController(),
    );
  }
}
