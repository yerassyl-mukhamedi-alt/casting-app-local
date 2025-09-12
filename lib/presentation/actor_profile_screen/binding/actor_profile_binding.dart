import 'package:get/get.dart';
import '../controller/actor_profile_controller.dart';
import '../../../core/app_export.dart';

class ActorProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ActorProfileController());
  }
}
