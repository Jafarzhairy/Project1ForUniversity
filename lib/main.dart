import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:get/route_manager.dart';
import 'package:ouron/Controller/LocalTranslation.dart';
import 'package:ouron/Controller/translation.dart';

import 'package:ouron/view/Log_In.dart';
import 'package:ouron/view/Register.dart';
import 'package:ouron/view/Rental.dart';
import 'package:ouron/view/Shared_Pref.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Shared_Pred.SharedPrefer();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  static double? heightMyPhine;

  static double? widthMyPhine;
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    widthMyPhine = 390;
    heightMyPhine = 934;
    return ScreenUtilInit(
      designSize: Size(widthMyPhine!, heightMyPhine!),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) => GetMaterialApp(
        translations: translation(),
        locale: Localtranslation.initLang,
        debugShowCheckedModeBanner: false,
        getPages: [GetPage(name: "/", page: () => Register())],
      ),
    );
  }
}
