import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get_navigation/src/root/get_material
import 'package:get/route_manager.dart';
import 'package:get_storage/get_storage.dart';
import 'package:ouron/Controller/ControllerNotefecation.dart';
import 'package:ouron/Controller/SettingController/settingController.dart';

import 'package:ouron/Controller/ControllerAPI.dart';
import 'package:ouron/Controller/LocalTranslation.dart';
import 'package:ouron/Controller/ShopController.dart';
import 'package:ouron/Controller/translation.dart';
import 'package:ouron/view/Cart.dart';
import 'package:ouron/view/Delay.dart';
import 'package:ouron/view/Learn.dart';
import 'package:ouron/view/MyOrders.dart';
import 'package:ouron/view/Register.dart';
import 'package:ouron/view/Settings.dart';
import 'package:ouron/view/Shop.dart';
import 'package:get/get.dart';
import 'package:ouron/view/Log_In.dart';
import 'package:ouron/view/MainScreen.dart';
import 'package:ouron/view/Shared_Pref.dart';
import 'package:ouron/view/ShopDetails.dart';
import 'package:ouron/view/VerifyAccount.dart';

import 'Controller/LocalTranslation.dart';
import 'Controller/translation.dart';
import 'view/Shop.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  await Shared_Pred.SharedPrefer();
  SettingsController1 controller = Get.put(SettingsController1());
  SettingsController1 OrdersController = Get.put(SettingsController1());
  String? token =
      (Shared_Pred.getStringData(key: "token") == null ||
          Shared_Pred.getStringData(key: "token") == "")
      ? Shared_Pred.getStringData(key: "tokenAG")
      : Shared_Pred.getStringData(key: "token");
  // Get.put(ShopController()).fetchDataAndShow();
  // Get.put(NotificationController()).unreadCount.refresh();
  // Get.put(ControllerAPI()).infoSeller();
  //  Get.put(ControllerAPI()).apiForShop();
  runApp(MyApp(token: token));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.token});

  final String? token;

  @override
  Widget build(BuildContext context) {
    Get.put(ControllerAPI());
    Localtranslation localtranslation = Get.put(Localtranslation());
    return GetBuilder<SettingsController1>(
      init: SettingsController1(),
      builder: (themController) {
        return ScreenUtilInit(
          designSize: Size(390, 934),
          minTextAdapt: true,
          splitScreenMode: true,
          builder: (context, child) => GetMaterialApp(
            themeMode: themController.them == "Dark"
                ? ThemeMode.dark
                : ThemeMode.light,
            translations: Translation(),

            theme: ThemeData.light(),
            // ثيم الدارك الافتراضي
            darkTheme: ThemeData.dark(),
            // الوضع اللي رح يشتغل عليه التطبيق أول ما يفتح

            // home: Shopdetails(),
            home:
                (Shared_Pred.getStringData(key: "token") == "" ||
                    Shared_Pred.getStringData(key: "token") == null ||
                    Shared_Pred.getStringData(key: "tokenAG") == "null" ||
                    Shared_Pred.getStringData(key: "tokenAG") == "")
                ? Delay()
                : Mainscreen(),
            locale: localtranslation.initLang,
            debugShowCheckedModeBanner: false,
            getPages: [
              GetPage(name: "/Shop", page: () => Shop()),
              GetPage(name: "/Login", page: () => Log_In()),
              GetPage(name: "/Regist", page: () => Register()),
              GetPage(name: "/MainScreen", page: () => Mainscreen()),
              GetPage(name: "/Cart", page: () => Cart()),
              GetPage(name: "/MyOrders", page: () => MyOrders()),
              GetPage(name: "/Learn", page: () => Learn()),
              GetPage(name: "/Settings", page: () => Settings()),
              GetPage(name: "/Verify", page: () => VerifyAccount()),
            ],
          ),
        );
      },
    );
  }
}
