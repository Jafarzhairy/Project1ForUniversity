import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:ouron/Components/TimerController.dart';
import 'package:ouron/Components/URLFromBackEnd.dart';
import 'package:ouron/view/Shared_Pref.dart';

class OrdersController extends GetxController {
  String? token =
      (Shared_Pred.getStringData(key: "token") == null ||
          Shared_Pred.getStringData(key: "token") == "")
      ? (Shared_Pred.getStringData(key: "tokenAG"))
      : Shared_Pred.getStringData(key: "token");

  List<dynamic> ordersList = [];
  bool isLoading = true;

  @override
  void onInit() {
    super.onInit();
    fetchOrders();
    // 🌟 مسحنا استدعاء setupWebSocket نهائياً من هنا
  }

  // =====================================
  // 1. جلب الطلبات من الـ API
  // =====================================
  Future<void> fetchOrders() async {
    isLoading = true;
    update();
    try {
      var response = await http.get(
        Uri.parse("$urlForBack/receipts"),
        headers: {
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      if (response.statusCode == 200) {
        var decodedData = jsonDecode(response.body);
        ordersList = decodedData['data'];
        print("✅ تم جلب الطلبات بنجاح");
      }
    } catch (e) {
      print("Error fetching orders: $e");
    } finally {
      isLoading = false;
      update();
    }
  }

  // =====================================
  // 2. استقبال الحدث من السوكيت الرئيسي (الزعيم)
  // =====================================
  // =====================================
  // 2. استقبال الحدث من السوكيت الرئيسي (الزعيم)
  // =====================================
  void updateOrderFromSocket(dynamic eventData) {
    if (eventData != null) {
      Map<String, dynamic> data = (eventData is String)
          ? jsonDecode(eventData)
          : eventData;

      print("داتا الطلب اللي وصلتنا من السوكيت: $data");

      String incomingTransactionId = data['transactionId']?.toString() ?? '';

      int index = ordersList.indexWhere(
        (o) => o['transaction_id'].toString() == incomingTransactionId,
      );

      if (index != -1) {
        // 🌟 1. توحيد حالة الأحرف (لأن حمزة باعتها onway بحرف صغير)
        String newStatus = data['status']?.toString().toLowerCase() ?? 'onway';
        ordersList[index]['transfer_status'] = newStatus;

        // 🌟 2. لغز الأصفار: تحويل المدة الزمنية إلى تاريخ كامل ليفهمه العداد!
        String rawTime = data['expectedArrivalAt']?.toString() ?? "00:00:00";
        String formattedTargetTime = rawTime;

        // إذا حمزة بعت الوقت كـ "00:10:00" (مدة قصيرة)، لازم نحوله لتاريخ هدف (Timestamp)
        if (rawTime.length <= 8 && rawTime.contains(':')) {
          List<String> parts = rawTime.split(':');
          if (parts.length >= 2) {
            int h = int.tryParse(parts[0]) ?? 0;
            int m = int.tryParse(parts[1]) ?? 0;
            int s = parts.length > 2 ? (int.tryParse(parts[2]) ?? 0) : 0;

            // إضافة المدة للوقت الحالي لنصنع تاريخ الهدف الكامل
            DateTime targetDate = DateTime.now().add(
              Duration(hours: h, minutes: m, seconds: s),
            );
         formattedTargetTime = targetDate.toString().split('.')[0]; // بيتحول لـ yyyy-MM-dd HH:mm:ss
          }
        }

        ordersList[index]['remaining_time'] = formattedTargetTime;

        Get.find<TimerController>().initTimerForOrder(
          index,
          formattedTargetTime, // 👈 تمرير التاريخ الصحيح للعداد
          newStatus, // 👈 تمرير الحالة بأحرف صغيرة
        );

        // إجبار الواجهة على التحديث فوراً
        ordersList = List.from(ordersList);
        update();
        print("✨✨ تم التحديث! العداد استلم الوقت الصحيح: $formattedTargetTime");
      } else {
        print(
          "⚠️ لم يتم العثور على الطلب بالشاشة برقم: $incomingTransactionId",
        );
      }
    }
  }

  // =====================================
  // 3. تأكيد الاستلام (I Get it)
  // =====================================
  Future<void> confirmDelivery(String transactionId, int index) async {
    try {
      Get.dialog(
        const Center(
          child: CircularProgressIndicator(color: Color(0xffD4AF37)),
        ),
        barrierDismissible: false,
      );

      var response = await http.put(
        Uri.parse("$urlForBack/transfer/$transactionId/finish"),
        headers: {
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      if (Get.isDialogOpen == true) Get.back();

      if (response.statusCode == 200) {
        ordersList[index]['transfer_status'] = 'finished';
        update();
        Get.snackbar(
          "Success",
          "تم استلام الطلب بنجاح",
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      if (Get.isDialogOpen == true) Get.back();
    }
  }
}
