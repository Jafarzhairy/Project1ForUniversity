import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:get/route_manager.dart';
import 'package:ouron/Controller/LocalTranslation.dart';
import 'package:ouron/Controller/translation.dart';
import 'package:ouron/view/Register.dart';
import 'package:ouron/view/Settings.dart';
import 'package:ouron/view/Shop.dart';
import 'package:get/get.dart';
import 'package:ouron/view/Log_In.dart';
import 'package:ouron/view/MainScreen.dart';
import 'package:ouron/view/Shared_Pref.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Shared_Pred.SharedPrefer();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(390, 934),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) => GetMaterialApp(
        theme: ThemeData(
          scaffoldBackgroundColor: const Color(0xff0C0A09),
          canvasColor: const Color(
            0xff0C0A09,
          ), // هاد هو السر اللي بيمنع الرمشة البيضاء!
        ),
        home: SafeArea(
          child: Container(color: Color(0xff0C0A09), child: Settings()),
        ),
        translations: translation(),
        locale: Localtranslation.initLang,
        debugShowCheckedModeBanner: false,
        getPages: [
          GetPage(name: "/Home", page: () => Shop()),
          GetPage(name: "/Login", page: () => Log_In()),
          GetPage(name: "/Regist", page: () => Register()),
          GetPage(name: "/MainScreen", page: () => Mainscreen()),
        ],
      ),
    );
  }
}
