import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ouron/Controller/ControllerAPI.dart';

class ShopController extends GetxController {
  ControllerAPI controllerAPI = Get.put(ControllerAPI());

  List<String> get listForTypeInstruments => [
    "ALL".tr,
    "OUDS".tr,
    "PIANOS".tr,
    "GUITARS".tr,
    "VIOLINS".tr,
    "Drums".tr,
    "SAXOPHONES".tr,
    "FLUTES".tr,
    "BASS_GUITARS".tr,
    "CELLOS".tr,
    "Trumpet".tr,
  ];

  int currentIndex = 0;
  late PageController pageController;

  String searchQuery = "";

  // 🌟 متغيرات جديدة لفلترة السعر
  double minPriceFilter = 0.0;
  double maxPriceFilter = 4000.0;
  bool isPriceFilterActive = false; // لمعرفة إذا المستخدم شغل الفلتر ولا لأ

  @override
  void onInit() {
    super.onInit();
    pageController = PageController(initialPage: currentIndex);
    fetchDataAndShow();
  }

  void fetchDataAndShow() async {
    await controllerAPI.apiForShop();
    update();
  }

  List<dynamic> get allProducts => controllerAPI.productsList;

  void searchInstruments(String query) {
    searchQuery = query;

    if (searchQuery.isNotEmpty && currentIndex != 0) {
      changeTab(0);
    } else {
      update();
    }
  }

  // 🌟 دالة الفلترة الشاملة (أقسام + بحث + سعر)
  List fillter() {
    List currentList = [];

    // 1️⃣ فلترة الأقسام
    if (currentIndex == 0) {
      currentList = allProducts;
    } else {
      String currentItem = listForTypeInstruments[currentIndex];
      String searchTerm = currentItem.toLowerCase();
      if (searchTerm.endsWith('s')) {
        searchTerm = searchTerm.substring(0, searchTerm.length - 1);
      }

      currentList = allProducts.where((product) {
        String title = product["title"].toString().toLowerCase();
        return title.contains(searchTerm);
      }).toList();
    }

    // 2️⃣ فلترة البحث
    if (searchQuery.isNotEmpty) {
      currentList = currentList.where((product) {
        // تأكدت إنو هون name أو title حسب الـ API تبعك
        String name = product["title"] != null
            ? product["title"].toString().toLowerCase()
            : product["name"].toString().toLowerCase();

        return name.startsWith(searchQuery.toLowerCase());
      }).toList();
    }

    // 🌟 3️⃣ فلترة السعر (الجديدة)
    if (isPriceFilterActive) {
      currentList = currentList.where((product) {
        // 💡 انتبه: بالكلاس تبع الـ UI إنت مسميها sale_price فاستخدمتها هون لنتفادى الأخطاء
        double productPrice =
            double.tryParse(product['sale_price'].toString()) ?? 0.0;

        return productPrice >= minPriceFilter && productPrice <= maxPriceFilter;
      }).toList();
    }

    return currentList;
  }

  // 🌟 تحديث دالة فلترة السعر
  void filterByPrice(double minPrice, double maxPrice) {
    minPriceFilter = minPrice;
    maxPriceFilter = maxPrice;
    isPriceFilterActive = true; // تفعيل فلتر السعر

    // إذا بدك لما يفلتر يرجعه لقسم ALL تلقائياً شيل التعليق عن السطر اللي تحت:
    // currentIndex = 0;

    update(); // 👈 هي بتخلي الشاشة ترجع تستدعي fillter() وتعرض المنتجات المفلترة
  }

  // 🌟 دالة لإلغاء فلتر السعر (ممكن تحتاجها بزر "Clear Filter" مستقبلاً)
  void clearPriceFilter() {
    isPriceFilterActive = false;
    update();
  }

  void changeTab(int index) {
    currentIndex = index;
    pageController.jumpToPage(index);
    update();
  }

  void changePage(int index) {
    currentIndex = index;
    update();
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
