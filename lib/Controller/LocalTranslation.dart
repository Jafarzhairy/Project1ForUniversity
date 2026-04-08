import 'dart:ui';

import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:ouron/view/Shared_Pref.dart';

class Localtranslation extends GetxController {
  static Locale initLang = Shared_Pred.getStringData(key: "lang") == null
      ? Get.deviceLocale!
      : Locale(Shared_Pred.getStringData(key: "lang")!);
  void changeLanguages(String codeLanguage) {
    Locale locale = Locale(codeLanguage);
    Shared_Pred.setStringData(key: "lang", value: codeLanguage);
    Get.updateLocale(locale);
  }
}
