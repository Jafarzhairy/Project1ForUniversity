import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ouron/Components/BottomNavigatorBar.dart';
import 'package:ouron/Components/HelperClassForShop.dart';
import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Controller/SettingController/settingController.dart';
import 'package:ouron/Components/textFormFieldForHomePage.dart';
import 'package:ouron/Controller/AudioController.dart';
import 'package:ouron/Controller/ControllerAPI.dart';
import 'package:ouron/Controller/SettingsController.dart';
import 'package:ouron/Controller/ShopController.dart';

class Shop extends StatefulWidget {
  const Shop({super.key});

  @override
  State<Shop> createState() => _ShopState();
}

class _ShopState extends State<Shop> {
  final AudioController audioController = Get.put(AudioController());
  final ShopController shopController = Get.put(ShopController());
  final ControllerAPI controllerAPI = Get.put(ControllerAPI());

  // 🌟 1. استدعاء كونترولر الثيم هون ضروري ليكون جاهز بالذاكرة
  final SettingsController1 themeController = Get.put(SettingsController1());

  @override
  void initState() {
    super.initState();
    //   audioController.apiForShop();
  }

  @override
  void dispose() {
    audioController.onClose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // 🌟 2. سميناه themeCtrl لحتى ما يتضارب مع اللي تحت أبداً
    return GetBuilder<SettingsController1>(
      builder: (themeCtrl) => GestureDetector(
        onTap: () {
          FocusManager.instance.primaryFocus?.unfocus();
        },
        child: Container(
          color: MyColor.homePagebackground, // هلق صار يتحدث فوراً!
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                // ضفت right مشان يكون متناسق من الطرفين
                padding: EdgeInsets.only(left: 24.w, right: 24.w, top: 20.h),
                child: Textformfieldforhomepage(),
              ),

              SizedBox(height: 32.h),

              // ===================================
              // 2. شريط الأقسام (كمان ثابت فوق)
              // ===================================
              Container(
                height: 40.h,
                child: GetBuilder<ShopController>(
                  // 🌟 3. سميناه shopCtrl لتفادي التضارب (Variable Shadowing)
                  builder: (shopCtrl) {
                    return ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: shopCtrl.listForTypeInstruments.length,
                      itemBuilder: (context, index) {
                        bool isSelected = shopCtrl.currentIndex == index;

                        return GestureDetector(
                          onTap: () => shopCtrl.changeTab(index),
                          child: Container(
                            margin: EdgeInsets.only(left: 40.w, right: 40.w),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  shopCtrl.listForTypeInstruments[index],
                                  style: TextStyle(
                                    fontSize: 16.sp,
                                    fontWeight: isSelected
                                        ? FontWeight.bold
                                        : FontWeight.normal,
                                    color: isSelected
                                        ? const Color(0xffD4AF37)
                                        : Colors.grey,
                                  ),
                                ),
                                if (isSelected)
                                  Container(
                                    margin: EdgeInsets.only(top: 4.h),
                                    height: 2.h,
                                    width: 30.w,
                                    color: const Color(0xffD4AF37),
                                  ),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),

              SizedBox(height: 30.h),

              Expanded(
                child: GetBuilder<ShopController>(
                  // 🌟 4. هون كمان سميناه shopCtrl
                  builder: (shopCtrl) {
                    return PageView.builder(
                      controller: shopCtrl.pageController,
                      onPageChanged: (index) => shopCtrl.changePage(index),
                      itemCount: shopCtrl.listForTypeInstruments.length,
                      itemBuilder: (context, pageIndex) {
                        List categoryProducts = shopCtrl.fillter();

                        return ListView.builder(
                          physics: const BouncingScrollPhysics(),
                          itemCount: categoryProducts.length,
                          itemBuilder: (context, listIndex) {
                            var product = categoryProducts[listIndex];

                            return Padding(
                              padding: EdgeInsets.only(
                                left: 24.w,
                                right: 24.w,
                                bottom: 20.h,
                              ),
                              child: Helperclassforshop(
                                name: product["title"],
                                price: (product["sale_price"] as num)
                                    .toDouble(),
                                audioPath: product["audio"],
                                listOfImage: product["image"],
                                isFavorite: product["is_favorite"],
                                id: product['id'],
                                nameOwner: product["owner_name"],
                                description: product["description"],
                                videoPath: product["video"], idSeller:product["owner_id"] ,
                              ),
                            );
                          },
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
