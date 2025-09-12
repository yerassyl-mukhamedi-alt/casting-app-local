import 'package:get/get.dart';
import '../../../core/app_export.dart';

class FilmProductionTeamsModel {
  Rx<String>? screenTitle;
  Rx<String>? backgroundImage;
  Rx<String>? logoImage;
  Rx<bool>? isLoading;

  FilmProductionTeamsModel({
    this.screenTitle,
    this.backgroundImage,
    this.logoImage,
    this.isLoading,
  });
}
