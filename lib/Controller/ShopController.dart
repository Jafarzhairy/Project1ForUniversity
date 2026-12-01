import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ouron/Controller/ControllerAPI.dart';

class ShopController extends GetxController {
  ControllerAPI controllerAPI = Get.put(ControllerAPI());

  // 🌟 1. القائمة الخاصة بالواجهة (تتغير حسب لغة التطبيق .tr)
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

  // 🌟 2. القائمة الأساسية للفلترة (ثابتة بالإنكليزي عشان تطابق الداتا تبع الباك إند دائماً)
  List<String> get baseTypeInstruments => [
    "ALL",
    "OUDS",
    "PIANOS",
    "GUITARS",
    "VIOLINS",
    "Drums",
    "SAXOPHONES",
    "FLUTES",
    "BASS_GUITARS",
    "CELLOS",
    "Trumpet",
  ];

  int currentIndex = 0;
  late PageController pageController;

  String searchQuery = "";

  double minPriceFilter = 0.0;
  double maxPriceFilter = 4000.0;
  bool isPriceFilterActive = false;

  @override
  void onInit() {
    super.onInit();
    pageController = PageController(initialPage: currentIndex);
    fetchDataAndShow();
  }

  void fetchDataAndShow() async {
    currentPage = 1;
    isLoadingMore = false;
    await controllerAPI.apiForShop(page: 1);
    update();
  }

  bool isLoadingMore = false;
  int currentPage = 1;
  int lastPage = 1;

  Future<void> refreshData() async {
    currentPage = 1;
    await controllerAPI.apiForShop(page: 1);
    update();
  }

  Future<void> loadMoreProducts() async {
    if (isLoadingMore || currentPage >= controllerAPI.shopLastPage) {
      return;
    }

    isLoadingMore = true;
    update();

    await Future.delayed(const Duration(milliseconds: 100));

    currentPage++;
    await controllerAPI.apiForShop(page: currentPage);

    isLoadingMore = false;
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

  List fillter() {
    List currentList = [];

    // 1️⃣ فلترة الأقسام
    if (currentIndex == 0) {
      currentList = allProducts;
    } else {
      // 🌟 السحر هون: استخدمنا المصفوفة الثابتة بالإنكليزي (baseTypeInstruments) بدل المصفوفة المترجمة
      String currentItem = baseTypeInstruments[currentIndex];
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
        String name = product["title"] != null
            ? product["title"].toString().toLowerCase()
            : product["name"].toString().toLowerCase();

        return name.startsWith(searchQuery.toLowerCase());
      }).toList();
    }

    // 3️⃣ فلترة السعر
    if (isPriceFilterActive) {
      currentList = currentList.where((product) {
        double productPrice =
            double.tryParse(product['sale_price'].toString()) ?? 0.0;

        return productPrice >= minPriceFilter && productPrice <= maxPriceFilter;
      }).toList();
    }

    return currentList;
  }

  void filterByPrice(double minPrice, double maxPrice) {
    minPriceFilter = minPrice;
    maxPriceFilter = maxPrice;
    isPriceFilterActive = true;
    update();
  }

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
