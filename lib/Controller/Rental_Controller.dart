import 'dart:convert';

import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:http/http.dart' as http;

class RentalController extends GetxController {
  List<String> ButtonName = ["Daily", "Weekly", "Monthly"];
  List<bool> ButtonSelected = [true, false, false];

  bool isExpanded = false;

  Map<String, dynamic> listOfInstrumentsForRent = {};

  void toggleExpanded() {
    isExpanded = !isExpanded;
    update();
  }

  void SelectButton(int index) {
    ButtonSelected = List.filled(3, false);
    ButtonSelected[index] = true;
    update();
  }

  Future<void> getAllInstrumentsForRent() async {
    try {
      var response = await http.get(
        Uri.parse("http://192.168.10.114:8000/api/products-for-rent"),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization':
              'Bearer 2|msB1YFzeZbmA5whC6ZW6BIE3HqcWMD1gGCCNLrCk3f110578',
        },
      );

      if (response.statusCode == 200) {
        listOfInstrumentsForRent =
            jsonDecode(response.body) as Map<String, dynamic>;
        print(
          "Instruments for rent fetched successfully: ${response.body} + ${listOfInstrumentsForRent['data']}",
        );
      } else {
        print(
          "Failed to fetch instruments for rent. Status code: ${response.statusCode} ${response.body}",
        );
      }
    } catch (e) {
      print("Error fetching instruments for rent: $e");
    }
  }
}
