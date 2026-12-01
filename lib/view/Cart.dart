import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ouron/Components/ForCart.dart/CartSummaryBox.dart';

import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Components/MyText.dart';
import 'package:ouron/Components/HelperForCart.dart';
import 'package:ouron/Controller/ControllerAPI.dart';
import 'package:ouron/Controller/SettingController/settingController.dart';

// استدعاء المكونات المفصولة
// import 'package:ouron/Components/CartSummaryBox.dart';

class Cart extends StatelessWidget {
  const Cart({super.key});

  @override
  Widget build(BuildContext context) {
    final ControllerAPI controllerAPI = Get.find<ControllerAPI>();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      controllerAPI.viewCart();
    });

    return GetBuilder<SettingsController1>(builder: (controller) => 
     Scaffold(
        appBar: AppBar(
          iconTheme: IconThemeData(color: const Color(0xffD4AF37), size: 30.r),
          backgroundColor: MyColor.drawerColor,
          title: MyText(
            yourtext: "14".tr, // 🌟 استخدمنا الترجمة هنا
            fontFamily: "EB Garamond",
            fontStyle: FontStyle.normal,
            textColor: MyColor.colorForTitleInFavorite,
            fontSize: 24.sp,
            fontWeight: FontWeight.bold,
          ),
          actions: [
            MyText(
              yourtext: "Symphony",
              fontFamily: "EB Garamond",
              textColor: const Color(0xffD4AF37),
              fontSize: 20.sp,
              fontWeight: FontWeight.w200,
              fontStyle: FontStyle.normal,
            ),
            SizedBox(width: 20.w),
          ],
        ),
        body: GetBuilder<ControllerAPI>(
          builder: (controller) {
            if (controller.isLoadingForCart) {
              return const Center(
                child: CircularProgressIndicator(color: Color(0xffD4AF37)),
              );
            }
      
            if (controller.cartList.isEmpty) {
              return Center(
                child: MyText(
                  yourtext: "Empty Cart".tr,
                  fontFamily: "Manrope",
                  textColor: const Color(0xffD4AF37),
                  fontSize: 36.sp,
                  fontWeight: FontWeight.bold,
                  fontStyle: FontStyle.normal,
                ),
              );
            }
      
            return Column(
              children: [
                // 🌟 استخدمنا Expanded بدل 500.h لحتى تناسب كل الشاشات بدون أخطاء
                Expanded(
                  child: ListView.separated(
                    itemCount: controller.cartList.length,
                    separatorBuilder: (context, index) => SizedBox(height: 10.h),
                    itemBuilder: (context, index) {
                      return Column(
                        children: [
                          Helperforcart(
                            image: controller.cartList[index]["product_image"],
                            name: controller.cartList[index]["product_name"],
                            price: double.parse(
                              controller.cartList[index]["unit_price"].toString(),
                            ),
                            index: index,
                            id: controller.cartList[index]["cart_ids"],
                            counter: controller.cartList[index]["quantity"],
                            itemsCount: controller.cartList[index]["items_count"],
                          ),
                        ],
                      );
                    },
                  ),
                ),
                SizedBox(height: 10.h),
      
                CartSummaryBox(),
      
                // 🌟 الصندوق السفلي
                SizedBox(height: 80.h), // مسافة عن أسفل الشاشة
              ],
            );
          },
        ),
      ),
    );
  }
}
