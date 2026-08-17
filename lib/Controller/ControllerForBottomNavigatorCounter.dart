import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:ouron/Components/MusicPlayCard.dart';
import 'package:ouron/Controller/AudioController.dart';
import 'package:ouron/Controller/ControllerAPI.dart';
import 'package:ouron/Controller/LearnController.dart';
import 'package:ouron/Controller/Rental_Controller.dart';

Learncontroller learnController = Get.put(Learncontroller());
RentalController rentController = Get.put(RentalController());

class ControllerForBottomNavigatorCounter extends GetxController {
  int currentIndex = 0;
  ControllerAPI controllerAPI = Get.find<ControllerAPI>();
  void changePage(int index) {
    currentIndex = index;
    // لتحديث واجهة Mainscreen

    // 👈 التعديل الجديد:
    // إذا كان الإندكس 0 (وهو إندكس صفحة Shop حسب مصفوفتك)
    if (index == 0) {
      try {
        controllerAPI.apiForShop();
      } catch (e) {
        print("الكنترولر مو شغال بعد");
      }
    }
    if (index == 4) {
      // قم باستدعاء الكنترولر الخاص بالصوت وتحديث البيانات
      // استخدم Get.find عشان تجيب نفس النسخة الموجودة بالذاكرة
      try {
        controllerAPI.getFavourits();
      } catch (e) {
        print("الكنترولر مو شغال بعد");
      }
    }
    if (index == 1) {
      // قم باستدعاء الكنترولر الخاص بالصوت وتحديث البيانات
      // استخدم Get.find عشان تجيب نفس النسخة الموجودة بالذاكرة
      try {
        learnController.getAllLessons();
      } catch (e) {
        print("الكنترولر مو شغال بعد");
      }
    }
    if (index == 2) {
      // قم باستدعاء الكنترولر الخاص بالصوت وتحديث البيانات
      // استخدم Get.find عشان تجيب نفس النسخة الموجودة بالذاكرة
      try {
        rentController.getAllInstrumentsForRent();
      } catch (e) {
        print("الكنترولر مو شغال بعد");
      }
    }
    update();
  }
}
