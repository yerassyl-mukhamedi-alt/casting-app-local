import 'package:get/get.dart';
import '../controller/specialist_registration_controller.dart';
import '../../../core/app_export.dart';

class SpecialistRegistrationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SpecialistRegistrationController>(
      () => SpecialistRegistrationController(),
    );
  }
}
