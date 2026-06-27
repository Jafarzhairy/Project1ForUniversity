import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ouron/Controller/ControllerAPI.dart';

class ShopController extends GetxController {
  ControllerAPI controllerAPI = Get.put(ControllerAPI());

  // تحويل القائمة إلى Getter ليتم إعادة ترجمتها مع كل تحديث للغة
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

  List fillter() {
    List currentList = [];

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

    if (searchQuery.isNotEmpty) {
      currentList = currentList.where((product) {
        //title
        String name = product["name"].toString().toLowerCase();

        return name.startsWith(searchQuery.toLowerCase());
      }).toList();
    }

    return currentList;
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
