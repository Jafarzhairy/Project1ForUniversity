import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SellController extends GetxController {
  // ==========================================
  // 1. المتغيرات الخاصة بحالة الأزرار (الراديو)
  // ==========================================
  int myState = 0; // 1 للآجار، 2 للبيع
  int instrumentType1 = 0; // قيمتها 1 إذا اختار آجار
  int instrumentType2 = 0; // قيمتها 1 إذا اختار بيع
  
  int stateInstrument = 0; // 1 للجديد، 2 للمستعمل
  String instrumentCondition = ""; // "new" أو "used"

  // ==========================================
  // 2. الكونترولرات الخاصة بالحقول النصية
  // ==========================================
  final TextEditingController titleController = TextEditingController();
  final TextEditingController descController = TextEditingController();
  final TextEditingController sellController = TextEditingController();
  final TextEditingController rentController = TextEditingController();
  final TextEditingController numController = TextEditingController();

  // ==========================================
  // 3. مفاتيح الفورم والسكرول (Keys)
  // ==========================================
  final GlobalKey scrollKey = GlobalKey();
  final GlobalKey<FormState> keyForDescription = GlobalKey();
  final GlobalKey<FormState> keyForSell = GlobalKey();
  final GlobalKey<FormState> keyForRent = GlobalKey();
  final GlobalKey<FormState> numberOfInstrumentKey = GlobalKey();

  // ==========================================
  // 4. دوال تحديث الحالة (بديل الـ setState)
  // ==========================================

  // دالة لتحديث حالة (بيع / آجار)
  void updateRentOrSell(int value) {
    myState = value;
    if (value == 1) { // اختار آجار
      instrumentType1 = 1;
      instrumentType2 = 0;
    } else if (value == 2) { // اختار بيع
      instrumentType1 = 0;
      instrumentType2 = 1;
    }
    update(); // 🌟 تحديث الواجهة فوراً
  }

  // دالة لتحديث حالة الآلة (جديد / مستعمل)
  void updateInstrumentCondition(int value) {
    stateInstrument = value;
    if (value == 1) {
      instrumentCondition = "new";
    } else if (value == 2) {
      instrumentCondition = "used";
    }
    update(); // 🌟 تحديث الواجهة فوراً
  }

  // ==========================================
  // 5. تنظيف الذاكرة عند الخروج من الصفحة
  // ==========================================
  @override
  void onClose() {
    // التخلص من الحقول لتفريغ الرام وتجنب تعليق البيانات
    titleController.dispose();
    descController.dispose();
    sellController.dispose();
    rentController.dispose();
    numController.dispose();
    super.onClose();
  }
  // ==========================================
  // 6. تفريغ الحقول بعد التنفيذ بنجاح
  // ==========================================
  void clearAllFields() {
    titleController.clear();
    descController.clear();
    sellController.clear();
    rentController.clear();
    numController.clear();

    // تصفير أزرار الراديو كمان لترجع للحالة الافتراضية
    myState = 0;
    instrumentType1 = 0;
    instrumentType2 = 0;
    stateInstrument = 0;
    instrumentCondition = "";

    update(); // 🌟 تحديث الواجهة عشان تفضى الحقول فوراً
  }
}