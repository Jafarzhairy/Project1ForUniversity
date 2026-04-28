import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:http/http.dart' as http;
import 'package:ouron/Components/URLFromBackEnd.dart';

class Apiforlogin extends GetxController {
  String token = "";
  String name = "";
  String imagePersonal = "";

  Future<void> apiForLogIn({
    required TextEditingController email,
    required TextEditingController password,
  }) async {
    try {
      var respone = await http.post(
        Uri.parse("$urlForLogIn/login"),
        body: json.encode({"email": email.text, "password": password.text}),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
        },
      );
      

      if (respone.statusCode == 200) {
        final data = json.decode(respone.body);
        final Map<String, dynamic> infoLogIn = data;
        token = infoLogIn["token"];
        name = infoLogIn["user"]["name"];
        imagePersonal = infoLogIn["user"]["imagePersonal"];
        Get.offAllNamed("/MainScreen");
      } else {
        final res = jsonDecode(respone.body);
        final Map<String, dynamic> data = res;
        Get.snackbar("error", data["message"]);
      }
    } catch (e) {
      print(e);
    }
    update();
  }
}
