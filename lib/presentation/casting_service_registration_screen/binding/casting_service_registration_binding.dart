import 'package:get/get.dart';
import '../controller/casting_service_registration_controller.dart';
import '../../../core/app_export.dart';

class CastingServiceRegistrationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => CastingServiceRegistrationController());
  }
}
