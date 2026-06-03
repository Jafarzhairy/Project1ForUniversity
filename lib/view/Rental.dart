import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_navigation/src/routes/transitions_type.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Components/MyText.dart';
import 'package:ouron/Components/button_helper.dart';
import 'package:ouron/Controller/Rental_Controller.dart';
import 'package:ouron/view/RentalDetails.dart';
import 'package:ouron/view/ShopDetails.dart';

RentalController rentcontroller = Get.put(RentalController());

class Rental extends StatelessWidget {
  const Rental({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 390.w,
      height: 850.h,
      decoration: BoxDecoration(
        gradient: RadialGradient(
          tileMode: TileMode.clamp,
          radius: 1,
          center: AlignmentGeometry.xy(0.8, 1.4),
          colors: [MyColor.darkMode, MyColor.mainColor.withAlpha(150)],
        ),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    margin: EdgeInsets.only(left: 24.w, top: 24.h, right: 24.w),
                    child: MyText(
                      yourtext: "World-Class\nRentals",
                      fontFamily: "EBGaramond",
                      fontStyle: FontStyle.normal,
                      textColor: MyColor.ThirdTextColor,
                      fontSize: 48,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.only(left: 24.w, top: 14.h, right: 24.w),
                    child: MyText(
                      yourtext:
                          "Experience the finest craftsmanship.\nRent professional-grade instruments for\nyour next performance or practice\nsession with flexible terms.",
                      fontFamily: "Manrope",
                      fontStyle: FontStyle.normal,
                      textColor: MyColor.secondTextColor,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                  Center(
                    child: Container(
                      margin: EdgeInsets.only(top: 32.h),
                      width: 340.w,
                      height: 1.h,
                      color: Colors.white.withOpacity(0.2),
                    ),
                  ),
                  FilterButton(context: context),
                  Center(
                    child: Container(
                      margin: EdgeInsets.only(top: 32.h),
                      width: 340.w,
                      height: 1.h,
                      color: Colors.white.withOpacity(0.2),
                    ),
                  ),
                  RentalInstrumant(),
                  RentalInstrumant(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class FilterButton extends StatelessWidget {
  final BuildContext context;
  const FilterButton({super.key, required this.context});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<RentalController>(
      init: RentalController(),
      builder: (controller) {
        return Container(
          margin: EdgeInsets.only(left: 22.w, right: 22.w),
          height: 60.h,

          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: controller.ButtonName.length,
            itemBuilder: (context, index) => Container(
              margin: EdgeInsets.only(top: 24.h, right: 12.w),
              decoration: BoxDecoration(
                border: Border.all(color: MyColor.secondTextColor),
                borderRadius: BorderRadius.circular(999.r),
                color: controller.ButtonSelected[index]
                    ? MyColor.darkMode
                    : MyColor.mainColor,
              ),
              height: 36.h,
              width: 102.w,
              child: MaterialButton(
                onPressed: () {
                  controller.SelectButton(index);
                },
                child: MyText(
                  yourtext: controller.ButtonName[index],
                  fontFamily: "Manrope",
                  fontStyle: FontStyle.normal,
                  textColor: controller.ButtonSelected[index]
                      ? MyColor.mainColor
                      : MyColor.ThirdTextColor,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class RentalInstrumant extends StatelessWidget {
  const RentalInstrumant({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<RentalController>(
      init: RentalController(),
      builder: (context) {
        return AnimatedContainer(
          duration: Duration(milliseconds: 800),
          curve: Curves.easeInOutCirc,
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: MyColor.ThirdTextColor.withAlpha(80),
                blurRadius: 20,
                offset: Offset(0, 10),
              ),
            ],
            borderRadius: BorderRadius.circular(12.r),
            color: MyColor.CardColor.withAlpha(240),
          ),
          width: 342.w,
          height: context.isExpanded ? 720.h : 484.h,
          margin: EdgeInsets.only(left: 24.w, top: 24.h, right: 24.w),
          child: Stack(
            children: [
              Container(
                width: 340.w,
                height: 288.h,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(12.r),
                    topRight: Radius.circular(12.r),
                  ),
                ),
                child: Image.asset(
                  "images/Screenshot 2026-04-16 121536.png",
                  fit: BoxFit.cover,
                ),
              ),
              Positioned(
                top: 312.h,
                left: 24.w,
                child: Row(
                  children: [
                    MyText(
                      yourtext: "Italian Master Cello",
                      fontFamily: "EBGaramond",
                      fontStyle: FontStyle.normal,
                      textColor: MyColor.ThirdTextColor,
                      fontSize: 24.sp,
                      fontWeight: FontWeight.w100,
                    ),
                    SizedBox(width: 50.w),
                    MyText(
                      yourtext: "\$85",
                      fontFamily: "EBGaramond",
                      fontStyle: FontStyle.normal,
                      textColor: MyColor.darkMode,
                      fontSize: 20.sp,
                      fontWeight: FontWeight.normal,
                    ),
                    MyText(
                      yourtext: " / day",
                      fontFamily: "EBGaramond",
                      fontStyle: FontStyle.normal,
                      textColor: MyColor.secondTextColor,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w900,
                    ),
                  ],
                ),
              ),
              Positioned(
                top: 352.h,
                left: 24.w,

                child: Container(
                  height: 40.h,
                  width: 292.w,
                  child: MyText(
                    yourtext:
                        "Hand-crafted spruce and maple with a deep, resonant voice. Perfect for solo recitals.",
                    fontFamily: "Manrope",
                    fontStyle: FontStyle.normal,
                    textColor: MyColor.secondTextColor,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.normal,
                  ),
                ),
              ),
              if (!context.isExpanded)
                Positioned(
                  top: 416.h,
                  left: 24.w,
                  child: buttonHelper(
                    high: 42.h,
                    width: 292.w,
                    color: MyColor.CardColor.withAlpha(240),
                    text: "VIEW DETAILS",
                    textsize: 14.sp,
                    BorderColor: MyColor.secondTextColor,
                    textcolor: MyColor.ThirdTextColor,
                    onPressed: () {
                      context.toggleExpanded();
                    },
                  ),
                ),

              Positioned(
                top: 16.h,
                left: 16.w,
                child: Container(
                  height: 23.h,
                  width: 90.w,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12.r),
                    color: MyColor.darkMode,
                  ),
                  child: Center(
                    child: MyText(
                      yourtext: "AVAILABLE",
                      fontFamily: "Manrope",
                      fontStyle: FontStyle.normal,
                      textColor: MyColor.mainColor,
                      fontSize: 10.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              if (context.isExpanded)
                Positioned(
                  top: 432.h,
                  left: 24.w,
                  child: MyText(
                    yourtext: "TERMS & CONDITIONS",
                    fontFamily: "Manrope",
                    fontStyle: FontStyle.normal,
                    textColor: MyColor.ThirdTextColor,
                    fontSize: 14,
                    fontWeight: FontWeight.normal,
                  ),
                ),
              if (context.isExpanded)
                Positioned(
                  top: 472.h,
                  left: 24.w,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.check, size: 20.w, color: MyColor.darkMode),
                      SizedBox(width: 8.w),
                      Container(
                        height: 108.h,
                        width: 276.w,
                        child: MyText(
                          yourtext:
                              "Professional tuning included before delivery.",
                          fontFamily: "Manrope",
                          fontStyle: FontStyle.normal,
                          textColor: MyColor.secondTextColor,
                          fontSize: 14,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                ),
              if (context.isExpanded)
                Positioned(
                  top: 524.h,
                  left: 24.w,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.check, size: 20.w, color: MyColor.darkMode),
                      SizedBox(width: 8.w),
                      Container(
                        height: 108.h,
                        width: 276.w,
                        child: MyText(
                          yourtext: "Climate-controlled transport required.",
                          fontFamily: "Manrope",
                          fontStyle: FontStyle.normal,
                          textColor: MyColor.secondTextColor,
                          fontSize: 14,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                ),
              if (context.isExpanded)
                Positioned(
                  top: 576.h,
                  left: 24.w,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.check, size: 20.w, color: MyColor.darkMode),
                      SizedBox(width: 8.w),
                      Container(
                        height: 108.h,
                        width: 276.w,
                        child: MyText(
                          yourtext: "Full insurance coverage mandatory.",
                          fontFamily: "Manrope",
                          fontStyle: FontStyle.normal,
                          textColor: MyColor.secondTextColor,
                          fontSize: 14,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                ),

              if (context.isExpanded)
                Positioned(
                  top: 628.h,
                  left: 24.w,
                  child: GetBuilder<RentalController>(
                    init: RentalController(),
                    builder: (controller) => buttonHelper(
                      high: 56,
                      width: 276,
                      color: MyColor.darkMode,
                      text: "RENT NOW",
                      textsize: 16,
                      BorderColor: MyColor.darkMode,
                      textcolor: MyColor.mainColor,
                      onPressed: () {
                        controller.getAllInstrumentsForRent();
                        // Get.to(
                        //   Shopdetails(),
                        //   transition: Transition.native,
                        //   duration: Duration(milliseconds: 300),
                        // );
                      },
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
