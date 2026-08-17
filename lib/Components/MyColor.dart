import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ouron/Controller/SettingController/settingController.dart';

class MyColor {
  // 🌟 التعديل الجذري: صرنا نقرأ الثيم مباشرة من الكونترولر تبعك بدل Get.isDarkMode
  static bool get isDark {
    // نتأكد إنو الكونترولر موجود بالذاكرة أولاً
    if (Get.isRegistered<SettingsController1>()) {
      return Get.find<SettingsController1>().them == "Dark";
    }
    // حالة افتراضية لو ما كان الكونترولر موجود (نادراً ما تصير)
    return Get.isDarkMode;
  }

  // الألوان العامة (نفس كودك تماماً، ما غيرت ولا لون)
  static Color get mainColor => isDark ? Color(0xff0C0A09) : Color(0xffFFFFFF);
  static Color get darkMode => Color(0xffD4AF37);
  static Color get secondTextColor =>
      isDark ? Color(0xffA8A29E) : Color(0xff57534E);
  static Color get ThirdTextColor =>
      isDark ? Color(0xffFFFFFF) : Color(0xff000000);

  static Color get CardColor => isDark ? Color(0xff171717) : Color(0xffF6F0E8);
  static Color get CardColorForPalyMusic =>
      isDark ? Color(0xff1C1917) : Color(0xffE5DCCF);
  static Color get CardColorForLearnMusic =>
      isDark ? Color(0xff23201D) : Color(0xffDCD4CB);
  static Color get CardColorForGoogle =>
      isDark ? Color(0xff23201D) : Color.fromARGB(255, 214, 209, 202);
  // ألوان الـ Sell
  static Color get colorForBackGroundSell => isDark
      ? Color.fromARGB(255, 0, 0, 0).withOpacity(0.5)
      : Color.fromARGB(255, 255, 255, 255).withOpacity(0.9);

  static Color get colorForTextInSell =>
      isDark ? Color(0xffffffff) : Color(0xff000000);

  static Color get colorForCardInSell => isDark
      ? Color.fromARGB(255, 27, 26, 25).withOpacity(0.5)
      : Color(0xffF6F0E8);

  static Color get colorForBorderInSell =>
      isDark ? Color(0xff292524) : Color.fromARGB(255, 128, 121, 119);

  static Color get colorForTextListAddNewInstrumentInSell =>
      isDark ? Color(0xffA8A29E) : Color(0xff605850);
  static Color get coll =>
      isDark ? Color(0xffA8A29E) : Color.fromARGB(255, 249, 232, 217);
  static Color get colorForTextFormFieldInSell =>
      isDark ? Color(0xff1C1917) : Color(0xffFAF5EE);

  // ألوان الـ AppBar والـ HomePage
  static Color get appBarColor =>
      isDark ? Color(0xff0A0A0A) : Color(0xffFAF5EE).withOpacity(0.8);
  static Color get drawerColor =>
      isDark ? Color(0xff000000) : Color(0xffFAF5EE);
  static Color get homePagebackground =>
      isDark ? Color(0xff0A0A0A) : Color(0xffFFFFFF);
  static Color get textFormFieldForHomePage =>
      isDark ? Color(0xff151515) : Color(0xffF0E9DD);
  static Color get bottomBorderForAppBar =>
      isDark ? Color(0xff3A302A).withOpacity(0.3) : Color(0xffDCD4CB);
  static Color get bottomNavigatorBar => isDark
      ? Color(0xff0A0A0A).withOpacity(0.95)
      : Color(0xffFAF5EE).withOpacity(0.90);

  // ألوان الـ Shop
  static Color get ColorForTextInShop =>
      isDark ? Color(0xffECE6DC) : Color(0xff2A2420);

  // ألوان الـ Dialog
  static Color get colorForBackGroundGialog =>
      isDark ? Color(0xff292524) : Color(0xffffffff);
  static Color get colorForTextInGialog =>
      isDark ? Color(0xffFFEDD5) : Color(0xff3A302A);
  static Color get colorForContainerCancelIconInGialog =>
      isDark ? Color(0xff1C1917) : Color(0xffffffff).withOpacity(0.5);

  // ألوان الـ Favorite
  static Color get BackGroundColorForFavprite =>
      isDark ? Color(0xff0C0A09) : Color(0xffFAF5EE);
  static Color get colorForTitleInFavorite =>
      isDark ? Color(0xffF5F5F4) : Color(0xff2A2420);
  static Color get colorForSubTitleInFavorite =>
      isDark ? Color(0xffA8A29E) : Color(0xff57534E);
  static Color get colorForCardBackGroundInFavorite =>
      isDark ? Color.fromARGB(255, 56, 51, 51) : Color(0xffF0E9DD);
  static Color get colorForNameInstrumentInFavorite =>
      isDark ? Color(0xffF5F5F4) : Color(0xff2A2420);
  static Color get colorForPriceInFavorite =>
      isDark ? Color(0xffA8A29E) : Color(0xff57534E);
  static Color get colorForBackGrounIconInFavorite => isDark
      ? Color(0xff0C0A09).withOpacity(0.2)
      : Color(0xffffffff).withOpacity(0.4);

  // ألوان أخرى
  static Color get colorForButtonInMyOrders => isDark
      ? Color(0xffD4AF37).withOpacity(0.1)
      : Colors.grey.withOpacity(0.1);
  static Color get colorForBellowInCart =>
      isDark ? Color(0xffA8A29E) : Color(0xff57534E);
  static Color get colorForContainerNotefecation =>
      isDark ? Color(0xffA8A29E) : Color.fromARGB(255, 87, 87, 87);
}
