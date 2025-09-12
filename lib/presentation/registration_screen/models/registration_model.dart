import 'package:get/get.dart';
import '../../../core/app_export.dart';

class RegistrationModel {
  Rx<String>? name;
  Rx<String>? contact;
  Rx<String>? password;
  Rx<String>? confirmPassword;
  Rx<bool>? termsAccepted;
  Rx<bool>? showPassword;
  Rx<bool>? showConfirmPassword;
  Rx<bool>? isRegistering;

  RegistrationModel({
    this.name,
    this.contact,
    this.password,
    this.confirmPassword,
    this.termsAccepted,
    this.showPassword,
    this.showConfirmPassword,
    this.isRegistering,
  });
}
