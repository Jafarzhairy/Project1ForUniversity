import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:get/route_manager.dart';
import 'package:ouron/Components/CardForFavorite.dart';
import 'package:ouron/Components/HelperForCart.dart';

import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Components/MyText.dart';
import 'package:ouron/Components/button_helper.dart';
import 'package:ouron/Controller/ControllerAPI.dart';
import 'package:ouron/Controller/ControllerForCart.dart';

class Cart extends StatefulWidget {
  const Cart({super.key});

  @override
  State<Cart> createState() => _CartState();
}

class _CartState extends State<Cart> {
  ControllerAPI controllerAPI = Get.find<ControllerAPI>();

  double shipping = 0;
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      fetchElementsForCart();
    });
  }

  void fetchElementsForCart() async {
    await controllerAPI.viewCart();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(
          color: Color(0xffD4AF37), // اللون اللي بدك ياه
          size: 30.r, // الحجم اللي بدك ياه
        ),
        backgroundColor: MyColor.drawerColorInDark,
        flexibleSpace: Container(
          margin: EdgeInsets.only(top: 37, left: 40.w, right: 40.w),
          child: ListTile(
            title: MyText(
              yourtext: "Your Cart",
              fontFamily: "EB Garamond",
              fontStyle: FontStyle.normal,
              textColor: MyColor.colorForTitleInFavoriteInDark,
              fontSize: 24.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        actions: [
          MyText(
            yourtext: "Symphony",
            fontFamily: "EB Garamond",
            fontStyle: FontStyle.normal,
            textColor: Color(0xffD4AF37),
            fontSize: 20.sp,
            fontWeight: FontWeight.w200,
          ),
          SizedBox(width: 10.w),

          SizedBox(width: 20.w),
        ],
      ),

      body: GetBuilder<ControllerAPI>(
        builder: (controller) => Center(
          child: controller.isLoadingForCart
              ? CircularProgressIndicator(color: Color(0xffD4AF37))
              : (controllerAPI.cartList.isNotEmpty)
              ? Column(
                  children: [
                    SizedBox(
                      height: 500.h,
                      width: 400.w,
                      child: GetBuilder<ControllerAPI>(
                        builder: (controller) => ListView.separated(
                          itemBuilder: (context, index) {
                            return Helperforcart(
                              image:
                                  controller.cartList[index]["product_image"],
                              name: controller.cartList[index]["product_name"],
                              price: double.parse(
                                controller.cartList[index]["unit_price"]
                                    .toString(),
                              ),
                              index: index,
                              id: controller.cartList[index]["cart_ids"],

                              counter: controller.cartList[index]["quantity"],
                            );
                          },
                          separatorBuilder: (context, index) =>
                              SizedBox(height: 10.h),
                          itemCount: controller.cartList.length,
                        ),
                      ),
                    ),
                    SizedBox(height: 20.h),
                    Center(
                      child: Container(
                        height: 230.h,
                        width: 320.w,
                        // margin: EdgeInsets.only(left: 10, top: 10),
                        decoration: BoxDecoration(
                          border: Border.all(color: Color(0xff1C1917)),
                          borderRadius: BorderRadius.all(Radius.circular(12.r)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 20.h),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                MyText(
                                  yourtext: "Subtotal",
                                  fontFamily: "Manrope",
                                  fontStyle: FontStyle.normal,
                                  textColor: MyColor.colorForBellowInCartInDark,
                                  fontSize: 18.sp,
                                  fontWeight: FontWeight(1),
                                ),

                                Center(
                                  child: GetBuilder<ControllerAPI>(
                                    builder: (controller) => MyText(
                                      yourtext:
                                          "${controller.totalPriceForCart}\$",
                                      fontFamily: "Manrope",
                                      fontStyle: FontStyle.normal,
                                      textColor:
                                          MyColor.colorForBellowInCartInDark,
                                      fontSize: 18.sp,
                                      fontWeight: FontWeight(1),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 10.h),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                MyText(
                                  yourtext: "Shipping",
                                  fontFamily: "Manrope",
                                  fontStyle: FontStyle.normal,
                                  textColor: MyColor.colorForBellowInCartInDark,
                                  fontSize: 18.sp,
                                  fontWeight: FontWeight(1),
                                ),

                                MyText(
                                  yourtext: "      Free",
                                  fontFamily: "Manrope",
                                  fontStyle: FontStyle.normal,
                                  textColor: MyColor.colorForBellowInCartInDark,
                                  fontSize: 18.sp,
                                  fontWeight: FontWeight(1),
                                ),
                              ],
                            ),
                            SizedBox(height: 5.h),
                            Center(
                              child: Container(
                                width: 230,
                                child: Divider(color: Color(0xff1C1917)),
                              ),
                            ),
                            SizedBox(height: 10.h),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                MyText(
                                  yourtext: "Total",
                                  fontFamily: "Manrope",
                                  fontStyle: FontStyle.normal,
                                  textColor: MyColor.colorForBellowInCartInDark,
                                  fontSize: 18.sp,
                                  fontWeight: FontWeight.bold,
                                ),

                                GetBuilder<ControllerAPI>(
                                  builder: (controller) => MyText(
                                    yourtext:
                                        "${controller.totalPriceForCart}\$",
                                    fontFamily: "Manrope",
                                    fontStyle: FontStyle.normal,
                                    textColor:
                                        MyColor.colorForBellowInCartInDark,
                                    fontSize: 18.sp,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 20),
                            InkWell(
                              onTap: () {},
                              child: Center(
                                child: buttonHelper(
                                  high: 45.h,
                                  width: 230.w,
                                  color: Color(0xffD4AF37),
                                  text: " PROCEED TO CHECKOUT",
                                  textsize: 16.r,
                                  BorderColor: Color(0xffD4AF37),
                                  textcolor: Color(0xffffffff),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                )
              : Center(
                  child: MyText(
                    yourtext: "Empty Cart",
                    fontFamily: "Manrope",
                    fontStyle: FontStyle.normal,
                    textColor: Color(0xffD4AF37),
                    fontSize: 36.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
        ),
      ),
    );
  }
}
