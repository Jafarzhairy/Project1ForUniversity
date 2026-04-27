import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ShopController extends GetxController {
  List<String> listForTypeInstruments = [
    "ALL",
    "OUDS",
    "PIANOS",
    "GUITARS",
    "VIOLINS",
  ];

  int currentIndex = 0;
  late PageController pageController;


  String searchQuery = "";

  @override
  void onInit() {
    super.onInit();
    pageController = PageController(initialPage: currentIndex);
  }

  List allProducts = [
    // ضفنا "type" لكل منتج ليتطابق مع الأسماء الموجودة بالشريط فوق
    {
      "type": "VIOLINS",
      "name": "Classic Violin",
      "price": 320.0,
      "audioPath": "viloin.m4a",
      "images": [Image.asset('images/images (1).jpg', fit: BoxFit.cover)],
    },
    {
      "type": "VIOLINS",
      "name": "Royal Violin",
      "price": 450.0,
      "audioPath": "violin2.m4a",
      "images": [Image.asset('images/images.jpg', fit: BoxFit.cover)],
    },
    {
      "type": "PIANOS",
      "name": "Grand Piano",
      "price": 1200.0,
      "audioPath": "piano1.m4a",
      "images": [Image.asset('images/images (1).jpg', fit: BoxFit.cover)],
    },
    {
      "type": "OUDS",
      "name": "Iraqi Oud",
      "price": 500.0,
      "audioPath": "oud1.m4a",
      "images": [Image.asset('images/images (2).jpg', fit: BoxFit.cover)],
    },
    {
      "type": "GUITARS",
      "name": "Acoustic Guitar",
      "price": 250.0,
      "audioPath": "guitar1.m4a",
      "images": [Image.asset('images/images.jpg', fit: BoxFit.cover)],
    },
  ];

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
      String cuttentItem = listForTypeInstruments[currentIndex];
      currentList = allProducts
          .where((product) => product["type"] == cuttentItem)
          .toList();
    }

    
    if (searchQuery.isNotEmpty) {
      currentList = currentList.where((product) {
        String name = product["name"]
            .toString()
            .toLowerCase(); 
       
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
