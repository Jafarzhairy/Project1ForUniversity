import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CartCheckoutController extends GetxController {
  // 1. حالة التوصيل
  int deliveryMethod = 1; // 1 = للشركة، 2 = من المتجر
  bool isGovernorateSelected = false;

  // 2. الكونترولرات
  final TextEditingController govController = TextEditingController();
  final TextEditingController officeController = TextEditingController();
  final TextEditingController siteController = TextEditingController();
final GlobalKey<FormState> siteKey = GlobalKey<FormState>();
  // 3. القوائم (اختصرنا التكرار المرعب اللي كان بكودك)
  final List<String> governorates = [
    "Damascus", "Tartous", "Latakia", "Rural Damascus", "Aleppo",
    "Homs", "Hama", "Idlib", "Deir ez-Zor", "Raqqa", "Hasakah",
    "Daraa", "As-Suwayda", "Quneitra",
  ];

  // دالة ذكية بترجع المكاتب حسب المحافظة (بدل ما نعمل 14 مصفوفة)
  List<String> getOfficesForGov(String gov) {
    if (gov == "Damascus") {
      return ["Almazeh Besides Almoasat Hospital", "Baramka besides SANA"];
    } else if (gov == "Deir ez-Zor") {
      return [
        "AlRashedeah besides Alhakem Hospital",
        "AlMeaden besides Alrahpa Castle",
        "Alpokamal besides Alshuhadaa Square"
      ];
    } else if (gov == "Latakia") {
      return ["Jableh besides Alshuhadaa Square", "Latakia Center"];
    }
    // مكاتب افتراضية لباقي المحافظات كبداية
    return ["Main Center in $gov", "Branch 2 in $gov"];
  }

  // 4. دوال التحديث
  void changeDeliveryMethod(int value) {
    deliveryMethod = value;
    update();
  }

  void selectGovernorate(String gov) {
    govController.text = gov;
    isGovernorateSelected = true;
    officeController.clear(); // تفريغ المكتب إذا غير المحافظة
    update();
  }

  void selectOffice(String office) {
    officeController.text = office;
    update();
  }

  @override
  void onClose() {
    govController.dispose();
    officeController.dispose();
    siteController.dispose();
    super.onClose();
  }
}