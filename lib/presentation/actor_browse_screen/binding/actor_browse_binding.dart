import 'package:get/get.dart';
import '../controller/actor_browse_controller.dart';
import '../../../core/app_export.dart';

class ActorBrowseBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ActorBrowseController());
  }
}
