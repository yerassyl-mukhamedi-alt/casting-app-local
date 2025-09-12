import 'package:get/get.dart';
import '../controller/film_production_teams_controller.dart';
import '../../../core/app_export.dart';

class FilmProductionTeamsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => FilmProductionTeamsController());
  }
}
