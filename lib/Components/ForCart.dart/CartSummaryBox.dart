import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ouron/Components/ForCart.dart/CheckoutBottomSheet.dart';

import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Components/MyText.dart';
import 'package:ouron/Components/button_helper.dart';
import 'package:ouron/Controller/ControllerAPI.dart';
// import 'package:ouron/Components/CheckoutBottomSheet.dart';

class CartSummaryBox extends StatelessWidget {
  const CartSummaryBox({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 320.w,
      padding: EdgeInsets.all(16.r),
      margin: EdgeInsets.only(left: 10.h),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xff1C1917)),
        borderRadius: BorderRadius.all(Radius.circular(12.r)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              MyText(
                yourtext: "Subtotal",
                fontFamily: "Manrope",
                textColor: MyColor.colorForBellowInCartInDark,
                fontSize: 18.sp,
                fontWeight: FontWeight.w500,
                fontStyle: FontStyle.normal,
              ),
              GetBuilder<ControllerAPI>(
                builder: (controller) => MyText(
                  yourtext: "${controller.totalPriceForCart}\$",
                  fontFamily: "Manrope",
                  textColor: MyColor.colorForBellowInCartInDark,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w500,
                  fontStyle: FontStyle.normal,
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
                textColor: MyColor.colorForBellowInCartInDark,
                fontSize: 18.sp,
                fontWeight: FontWeight.w500,
                fontStyle: FontStyle.normal,
              ),
              MyText(
                yourtext: "      Free",
                fontFamily: "Manrope",
                textColor: MyColor.colorForBellowInCartInDark,
                fontSize: 18.sp,
                fontWeight: FontWeight.w500,
                fontStyle: FontStyle.normal,
              ),
            ],
          ),
          SizedBox(height: 10.h),
          const Divider(color: Color(0xff1C1917)),
          SizedBox(height: 10.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              MyText(
                yourtext: "Total",
                fontFamily: "Manrope",
                textColor: MyColor.colorForBellowInCartInDark,
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.normal,
              ),
              GetBuilder<ControllerAPI>(
                builder: (controller) => MyText(
                  yourtext: "${controller.totalPriceForCart}\$",
                  fontFamily: "Manrope",
                  textColor: MyColor.colorForBellowInCartInDark,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                  fontStyle: FontStyle.normal,
                ),
              ),
            ],
          ),
          SizedBox(height: 20.h),
          InkWell(
            onTap: () {
              // 🌟 استدعاء النافذة السفلية بكل نظافة
              CheckoutBottomSheet.show(context);
            },
            child: Center(
              child: buttonHelper(
                high: 45.h,
                width: 230.w,
                color: const Color(0xffD4AF37),
                text: " PROCEED TO CHECKOUT",
                textsize: 16.r,
                BorderColor: const Color(0xffD4AF37),
                textcolor: const Color(0xffffffff),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
