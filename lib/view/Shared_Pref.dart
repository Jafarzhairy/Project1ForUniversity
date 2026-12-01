import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:get/route_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Shared_Pred {
  static late SharedPreferences share;
  static Future<void> SharedPrefer() async {
    share = await SharedPreferences.getInstance();
  }

  static void setStringData({required String key, required String value}) {
    share.setString(key, value);
  }

  static String? getStringData({required String key}) {
    return share.getString(key);
  }
  static void removeStringData({required String key}) {
    share.remove(key);
  }

}
