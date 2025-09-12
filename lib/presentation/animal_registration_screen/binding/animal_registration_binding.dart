import 'package:get/get.dart';
import '../controller/animal_registration_controller.dart';
import '../../../core/app_export.dart';

class AnimalRegistrationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AnimalRegistrationController>(
      () => AnimalRegistrationController(),
    );
  }
}
