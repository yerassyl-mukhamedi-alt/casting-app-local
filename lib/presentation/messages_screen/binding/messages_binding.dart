import 'package:get/get.dart';
import '../controller/messages_controller.dart';
import '../../../core/app_export.dart';

class MessagesBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => MessagesController());
  }
}
