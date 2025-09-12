import 'package:get/get.dart';
import '../controller/registration_controller.dart';
import '../../../core/app_export.dart';

class RegistrationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => RegistrationController());
  }
}
