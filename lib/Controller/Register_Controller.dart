import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class RegisterController extends GetxController {
  GlobalKey<FormState> keyFullName = GlobalKey();
  TextEditingController controllerFullName = TextEditingController();

  GlobalKey<FormState> keyEmail = GlobalKey();
  TextEditingController controllerEmail = TextEditingController();

  GlobalKey<FormState> keyPassword = GlobalKey();
  TextEditingController controllerPassword = TextEditingController();

  bool RulesChecked = false;

  void onRulesCheckedChanged(bool? value) {
    RulesChecked = value!;
    update();
  }
}
