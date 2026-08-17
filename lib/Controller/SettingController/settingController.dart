import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:ouron/view/Shared_Pref.dart';

class SettingsController1 extends GetxController {
  String them = "Dark"; // القيمة الافتراضية المبدئية
  bool newThem = true;

  // 🌟 هاد اللي كان ناقصك: استرجاع القيمة عند فتح التطبيق
  @override
  void onInit() {
    super.onInit();
    // جلب الثيم المحفوظ من الذاكرة
    String? savedTheme = Shared_Pred.getStringData(key: "theme");
    
    // إذا لقينا ثيم محفوظ بالذاكرة، منسلمه للمتغير them
    if (savedTheme != null && savedTheme.isNotEmpty) {
      them = savedTheme;
    }
  }

  // دالة لتغيير الثيم (نفس كودك تماماً، ما غيرت فيه شي)
  void toggleTheme() {
    if (them == "Dark") {
      them = "Light";
      Shared_Pred.setStringData(key: "theme", value: "Light");
      Get.changeThemeMode(ThemeMode.light);
    } else {
      them = "Dark";
      Shared_Pred.setStringData(key: "theme", value: "Dark");
      Get.changeThemeMode(ThemeMode.dark);
    }
    update(); 
  }
}