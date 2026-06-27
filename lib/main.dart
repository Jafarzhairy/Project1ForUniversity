import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get_navigation/src/root/get_material
import 'package:get/route_manager.dart';
import 'package:get_storage/get_storage.dart';
import 'package:ouron/Controller/ControllerAPI.dart';
import 'package:ouron/Controller/LocalTranslation.dart';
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

import 'Controller/LocalTranslation.dart';
import 'Controller/translation.dart';
import 'view/Shop.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Shared_Pred.SharedPrefer();
  String? token =
      (Shared_Pred.getStringData(key: "token") == null ||
          Shared_Pred.getStringData(key: "token") == "")
      ? Shared_Pred.getStringData(key: "tokenAG")
      : Shared_Pred.getStringData(key: "token");
  runApp(MyApp(token: token));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.token});

  final String? token;

  @override
  Widget build(BuildContext context) {
    Get.put(ControllerAPI());
    Localtranslation localtranslation = Get.put(Localtranslation());
    return ScreenUtilInit(
      designSize: Size(390, 934),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) => GetMaterialApp(
        translations: translation(),
        theme: ThemeData(
          scaffoldBackgroundColor: const Color(0xff0C0A09),
          canvasColor: const Color(
            0xff0C0A09,
          ), // هاد هو السر اللي بيمنع الرمشة البيضاء!
        ),

          // home: Shopdetails(),
        home: 
        (token == "" || token == null) ? Delay() : Mainscreen(),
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
        ],
      ),
    );
  }
}
