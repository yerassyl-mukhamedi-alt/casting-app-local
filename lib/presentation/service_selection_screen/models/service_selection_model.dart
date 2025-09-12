import 'package:get/get.dart';
import '../../../core/app_export.dart';

class ServiceSelectionModel {
  Rx<String>? selectedService;

  ServiceSelectionModel({this.selectedService});
}

class ServiceModel {
  Rx<String>? id;
  Rx<String>? name;
  Rx<String>? iconPath;
  Rx<String>? serviceType;

  ServiceModel({
    this.id,
    this.name,
    this.iconPath,
    this.serviceType,
  });
}
