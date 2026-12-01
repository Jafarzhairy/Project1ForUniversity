import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:http/http.dart' as http;
import 'package:ouron/Components/URLFromBackEnd.dart' as URLForBackEnd;
import 'package:ouron/Controller/Rental_Controller.dart';
import 'package:ouron/view/Shared_Pref.dart';

class Sellerprofilecontroller extends GetxController {
  Map<String, dynamic> listSellerProfile = {};
  Future<void> getSellerProfile(int idSeller) async {
    update();

    try {
      String? token =
          (Shared_Pred.getStringData(key: "token") == null ||
              Shared_Pred.getStringData(key: "token") == "")
          ? (Shared_Pred.getStringData(key: "tokenAG"))
          : Shared_Pred.getStringData(key: "token");
      var response = await http.get(
        Uri.parse("${URLForBackEnd.urlForBack}/seller/$idSeller/profile"),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        listSellerProfile =
            jsonDecode(response.body)["data"] as Map<String, dynamic>;
        print("Seller profile fetched successfully: $listSellerProfile");
      } else {
        print(
          "Failed to fetch seller profile. Status code: ${response.statusCode}",
        );
      }
    } catch (e) {
      print("Error fetching seller profile: $e");
    } finally {
      update();
    }
  }
}
