import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:http/http.dart' as http;
import 'package:ouron/Components/URLFromBackEnd.dart';
import 'package:ouron/Controller/ControllerAPI.dart';

class RentalDetailsController extends GetxController {
  Future<void> addToCart(
    int id,
    String? type,
    int? quantity,
    String? startDate,
    String? endDate,
  ) async {
    if (type == "rent") {
      try {
        var request = await http.post(
          Uri.parse("$urlForBack/Cart/add"),
          body: json.encode({
            "product_id": id,
            "type": type,
            "quantity": quantity,
            "rent_start_date": startDate,
            "rent_end_date": endDate,
          }),
          headers: {
            "Content-Type": "application/json",
            "Accept": "application/json",
            "Authorization": "Bearer ${Get.find<ControllerAPI>().token}",
          },
        );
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
        } else {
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
    } else {
      try {
        var request = await http.post(
          Uri.parse("$urlForBack/Cart/add"),
          body: json.encode({
            "product_id": id,
            "type": type,
            "quantity": quantity,
          }),
          headers: {
            "Content-Type": "application/json",
            "Accept": "application/json",
            "Authorization": "Bearer ${Get.find<ControllerAPI>().token}",
          },
        );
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
        } else {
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

    // 1. تعبئة الصورة الأولى
  }

  // Controller implementation
}
