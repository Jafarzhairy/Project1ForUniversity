import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:ouron/Controller/AudioController.dart';
import 'package:ouron/Controller/ControllerAPI.dart';

class ControllerForBottomNavigatorCounter extends GetxController {
  int currentIndex = 0;

  void changePage(int index) {
    currentIndex = index;
    // لتحديث واجهة Mainscreen

    // 👈 التعديل الجديد:
    // إذا كان الإندكس 0 (وهو إندكس صفحة Shop حسب مصفوفتك)
    if (index == 0) {
      // قم باستدعاء الكنترولر الخاص بالصوت وتحديث البيانات
      // استخدم Get.find عشان تجيب نفس النسخة الموجودة بالذاكرة
      try {
        Get.find<ControllerAPI>().apiForShop();
      } catch (e) {
        print("الكنترولر مو شغال بعد");
      }
    }
    update();
  }
}
