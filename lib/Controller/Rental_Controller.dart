import 'dart:convert';
import 'package:flutter/material.dart'; // 👈 تأكد من وجودها
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:ouron/Components/URLFromBackEnd.dart' as URLForBackEnd;
import 'package:ouron/Controller/ControllerAPI.dart';
import 'package:ouron/view/Shared_Pref.dart';

ControllerAPI apiController = Get.put(ControllerAPI());

class RentalController extends GetxController {
  // 🌟 عرفنا مراقب السكرول هون
  ScrollController scrollController = ScrollController();

  List<String> ButtonName = ["Daily", "Weekly", "Monthly"];
  List<bool> ButtonSelected = [true, false, false];

  int? expandedIndex;
  List<dynamic> rentalProducts = [];
  bool isLoading = true;
  bool isLoadingMore = false;
  int currentPage = 1;
  int lastPage = 1;

  @override
  void onInit() {
    super.onInit();
    getAllInstrumentsForRent(page: 1);

    // 🌟 السحر هون: ربطنا حساس السحب بالكنترولر مباشرة!
    scrollController.addListener(() {
      if (scrollController.position.pixels >=
          scrollController.position.maxScrollExtent - 50) {
        if (!isLoadingMore) {
          loadMoreRentals();
        }
      }
    });
  }

  @override
  void onClose() {
    scrollController.dispose(); // 👈 لتنظيف الذاكرة بس تطلع من التطبيق
    super.onClose();
  }

  // ... باقي الكود تبعك متل ما هو تماماً (loadMoreRentals و refreshData الخ..)

  // 🌟 التعديل هون: ضفنا هي الدالة لتصفير العدادات وجلب الداتا من الصفر بأمان
  void fetchDataAndShow() async {
    currentPage = 1;
    isLoadingMore = false;
    await getAllInstrumentsForRent(page: 1);
  }

  void toggleExpanded(int index) {
    if (expandedIndex == index) {
      expandedIndex = null;
    } else {
      expandedIndex = index;
    }
    update();
  }

  void SelectButton(int index) {
    ButtonSelected = List.filled(3, false);
    ButtonSelected[index] = true;
    update();
  }

  // 🌟 دالة السحب من فوق (تحديث كامل)
  Future<void> refreshData() async {
    currentPage = 1; // 👈 تصفير العداد عشان يرجع يحمل الصفحة الأولى
    isLoadingMore = false;
    await getAllInstrumentsForRent(page: 1, isRefresh: true);
  }

  // 🌟 دالة جلب المزيد (لما تنزل لآخر الشاشة) - (هون حل مشكلة الصفنة)
  Future<void> loadMoreRentals() async {
    print(
      "🔍 فحص الإيجار: الصفحة الحالية ($currentPage) | آخر صفحة ($lastPage)",
    );

    if (isLoadingMore || currentPage >= lastPage) {
      print("🛑 وصلنا لآخر صفحة بالإيجار!");
      return;
    }

    isLoadingMore = true;
    update(); // 1️⃣ إظهار الدائرة الزرقاء تحت

    // 🌟 2️⃣ السحر هون (حل الصفنة): إجبار المعالج يوقف 100 ميلي ثانية ليرسم الدائرة قبل ما يضرب السيرفر
    await Future.delayed(const Duration(milliseconds: 100));

    currentPage++;
    await getAllInstrumentsForRent(page: currentPage); // 3️⃣ جلب الداتا الجديدة

    isLoadingMore = false;
    update(); // 4️⃣ إخفاء الدائرة
  }

  // 🌟 دالة الـ API الأساسية المعدلة
  Future<void> getAllInstrumentsForRent({
    int page = 1,
    bool isRefresh = false,
  }) async {
    // إذا عم نحدث من فوق، مافي داعي نخفي كل الشاشة، منخلي الدائرة الصغيرة اللي فوق تلف
    if (page == 1 && !isRefresh) {
      isLoading = true;
      update();
    }

    String? token =
        (Shared_Pred.getStringData(key: "token") == null ||
            Shared_Pred.getStringData(key: "token") == "")
        ? (Shared_Pred.getStringData(key: "tokenAG"))
        : Shared_Pred.getStringData(key: "token");

    try {
      var response = await http.get(
        Uri.parse("${URLForBackEnd.urlForBack}/products-for-rent?page=$page"),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        var decodedData = jsonDecode(response.body);

        if (page == 1) {
          rentalProducts = List.from(decodedData['data']);
        } else {
          rentalProducts.addAll(List.from(decodedData['data']));
        }

        // 🌟 حماية قوية لجلب رقم آخر صفحة شو ما كان شكل استجابة السيرفر
        if (decodedData.containsKey('meta') && decodedData['meta'] != null) {
          lastPage = decodedData['meta']['last_page'] ?? 1;
        } else if (decodedData.containsKey('last_page')) {
          lastPage = decodedData['last_page'] ?? 1;
        }

        print(
          "✅ تم جلب الإيجار للصفحة: $page | العدد الكلي: ${rentalProducts.length}",
        );
      } else {
        print("❌ خطأ: ${response.statusCode}");
      }
    } catch (e) {
      print("❌ خطأ بالاتصال: $e");
    } finally {
      if (page == 1) isLoading = false;
      update();
    }
  }
}
