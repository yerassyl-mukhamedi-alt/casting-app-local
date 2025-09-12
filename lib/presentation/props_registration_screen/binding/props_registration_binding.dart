import 'package:get/get.dart';
import '../controller/props_registration_controller.dart';

class PropsRegistrationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => PropsRegistrationController());
  }
}