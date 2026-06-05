import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:http/http.dart' as http;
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

  Future<void> RegisterApi({
    required File? image1,
    required File? image2,
  }) async {
    try {
      var request = http.MultipartRequest(
        'POST',
        Uri.parse("http://192.168.1.109:8000/api/register"),
      );

      request.headers.addAll({"Accept": "application/json"});

      request.fields['name'] = controllerFullName.text;
      request.fields['email'] = controllerEmail.text;
      request.fields['password'] = controllerPassword.text;

      // 1. تعبئة الصورة الأولى
      if (image1 != null) {
        request.files.add(
          await http.MultipartFile.fromPath('imagePersonal', image1.path),
        );
      }

      if (image2 != null) {
        request.files.add(
          await http.MultipartFile.fromPath('imageId', image2.path),
        );
      }

      var streamedResponse = await request.send();

      var response = await http.Response.fromStream(streamedResponse);

      if (response.statusCode == 201 || response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);

        Get.snackbar(
          "Success",
          data["message"],
          backgroundColor: Colors.green,
          colorText: Colors.white,
          duration: Duration(seconds: 8),
        );
      } else {
        print(controllerFullName.text);
        print(controllerEmail.text);
        // حالة الفشل
        final Map<String, dynamic> data = jsonDecode(response.body);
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
