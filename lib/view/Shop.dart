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
                  builder: (shopCtrl) {
                    return PageView.builder(
                      controller: shopCtrl.pageController,
                      onPageChanged: (index) => shopCtrl.changePage(index),
                      itemCount: shopCtrl.listForTypeInstruments.length,
                      itemBuilder: (context, pageIndex) {
                        List categoryProducts = shopCtrl.fillter();

                        // 🌟 السحر هون: حطينا التحديث فوق لستة المنتجات العمودية
                        return RefreshIndicator(
                          color: Colors.blue,
                          backgroundColor: Colors.white,
                          onRefresh: () async {
                            // 🌟 هون بتحط كود ضربة الـ API الأساسية لصفحة الشوب
                            print("جاري تحديث المنتجات...");
                            // await Future.delayed(const Duration(seconds: 1));
                            await controllerAPI.apiForShop();
                            shopCtrl.update();
                          },
                          child: RefreshIndicator(
                            color:
                                Colors.blue, // 🌟 الدائرة الزرقاء للسحب من فوق
                            backgroundColor: Colors.white,
                            onRefresh: () async {
                              // 🌟 السحب من فوق دائماً بيجيب الصفحة الأولى (تحديث كامل)
                              await shopCtrl.refreshData();
                            },
                            // 🌟 NotificationListener لاكتشاف الوصول لآخر الشاشة (Load More)
                            child: NotificationListener<ScrollNotification>(
                              onNotification: (ScrollNotification scrollInfo) {
                                // 🌟 1. حساس السحب العمودي + مسافة أمان 10 بكسل
                                if (scrollInfo.metrics.axis == Axis.vertical &&
                                    !shopCtrl.isLoadingMore &&
                                    scrollInfo.metrics.pixels >=
                                        scrollInfo.metrics.maxScrollExtent -
                                            10) {
                                  print("🔥 يلا نحمل الصفحة التانية...");
                                  shopCtrl.loadMoreProducts();
                                }
                                return false;
                              },
                              child: ListView.builder(
                                physics: const AlwaysScrollableScrollPhysics(),
                                // 🌟 2. السحر هون: ضفنا 1 للعدد إذا كان عم يحمل ليوسع مكان للدائرة
                                itemCount:
                                    categoryProducts.length +
                                    (shopCtrl.isLoadingMore ? 1 : 0),
                                itemBuilder: (context, listIndex) {
                                  // 🌟 3. إذا وصلنا لآخر عنصر والتحميل شغال، ارسم الدائرة الزرقاء تحت
                                  if (listIndex == categoryProducts.length) {
                                    return Padding(
                                      padding: EdgeInsets.symmetric(
                                        vertical: 20.h,
                                      ),
                                      child: const Center(
                                        child: CircularProgressIndicator(
                                          color: Colors.blue,
                                        ),
                                      ),
                                    );
                                  }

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
                                      audioPath: product["audio"] ?? "",
                                      listOfImage: product["image"] ?? [],
                                      isFavorite:
                                          product["is_favorite"] ?? false,
                                      id: product['id'],
                                      nameOwner: product["owner_name"],
                                      description: product["description"] ?? "",
                                      videoPath: product["video"] ?? "",
                                      idSeller: product["owner_id"],
                                      area: "${product['governorate']}",
                                      condition: "${product['condition']}",
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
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
