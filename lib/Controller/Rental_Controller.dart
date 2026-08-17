import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:ouron/Components/URLFromBackEnd.dart' as URLForBackEnd;
import 'package:ouron/Controller/ControllerAPI.dart';

ControllerAPI apiController = Get.put(ControllerAPI());

class RentalController extends GetxController {
  List<String> ButtonName = ["Daily", "Weekly", "Monthly"];
  List<bool> ButtonSelected = [true, false, false];

  String? token = apiController.token;

  // 1. استبدلنا البولين بـ index لتوسيع كارت واحد فقط بشكل مستقل
  int? expandedIndex;

  // String? url =
  //     URLForBackEnd.urlForBack; // استخدمنا المتغير من ملف URLFromBackEnd.dart

  Map<String, dynamic> listOfInstrumentsForRent = {};
  bool isLoading = true; // مؤشر تحميل البيانات

  @override
  void onInit() {
    super.onInit();

    // جلب البيانات تلقائياً عند تشغيل الـ Controller
  }

  void toggleExpanded(int index) {
    if (expandedIndex == index) {
      expandedIndex = null; // إغلاقه إذا كان مفتوحاً وضغطت عليه مجدداً
    } else {
      expandedIndex = index; // فتح الكارت المحدد
    }
    update();
  }

  void SelectButton(int index) {
    ButtonSelected = List.filled(3, false);
    ButtonSelected[index] = true;
    update();
  }
  
  Future<void> getAllInstrumentsForRent() async {
    isLoading = true;
    update();

    print("Token in RentalController: $token");
    try {
      var response = await http.get(
        Uri.parse("${URLForBackEnd.urlForBack}/products-for-rent"),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        listOfInstrumentsForRent =
            jsonDecode(response.body) as Map<String, dynamic>;
        print("Instruments for rent fetched successfully.");
        print(listOfInstrumentsForRent);
      } else {
        print(
          "Failed to fetch instruments for rent. Status code: ${response.statusCode}",
        );
      }
    } catch (e) {
      print("Error fetching instruments for rent: $e");
    } finally {
      isLoading = false; // إنهاء حالة التحميل في كل الأحوال
      update();
    }
  }
}
