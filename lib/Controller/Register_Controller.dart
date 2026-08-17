import 'dart:convert';


import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:http/http.dart' as http;
import 'package:ouron/Components/URLFromBackEnd.dart';
import 'package:ouron/Controller/ControllerimagePicker.dart';

GetxController imagePickerController = Get.put(ControllerimagePicker());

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

  void clearTextFormFields() {
    controllerFullName.clear();
    controllerEmail.clear();
    controllerPassword.clear();
    onRulesCheckedChanged(false);
  }

  Future<void> registerApi() async {
    try {
      var request = await http.post(
        
        Uri.parse("$urlForBack/register"),body: json.encode({"name": controllerFullName.text, "email": controllerEmail.text,"password": controllerPassword.text}), headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
        },
      );

    

      // 1. تعبئة الصورة الأولى

     
      if (request.statusCode == 201 || request.statusCode == 200) {
        print(
          "*******************************--------------------------------",
        );
        final Map<String, dynamic> data = jsonDecode(request.body);

        Get.snackbar(
          "Success",
          data["message"],
          backgroundColor: Colors.green,
          colorText: Colors.white,
          duration: Duration(seconds: 8),
        );
        clearTextFormFields();
        Get.offAllNamed("/Login");
      } else {
        print(controllerFullName.text);
        print(controllerEmail.text);
        // حالة الفشل
        final Map<String, dynamic> data = jsonDecode(request.body);
        Get.snackbar(
          "Error",
          data["message"] ?? "حدث خطأ غير معروف",
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar("error1", e.toString(), backgroundColor: Colors.red);
      print(e);
    }
    update();
  }
}
