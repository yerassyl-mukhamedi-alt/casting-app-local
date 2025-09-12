import 'package:get/get.dart';
import '../controller/equipment_registration_controller.dart';
import '../../../core/app_export.dart';

class EquipmentRegistrationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => EquipmentRegistrationController());
  }
}
