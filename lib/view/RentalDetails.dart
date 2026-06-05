import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Components/MyText.dart';
import 'package:ouron/Components/button_helper.dart';

class Rentaldetails extends StatelessWidget {
  const Rentaldetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyColor.mainColor,

      appBar: AppBar(
        iconTheme: IconThemeData(color: MyColor.darkMode, size: 20.sp),
        shadowColor: MyColor.darkMode,
        backgroundColor: MyColor.mainColor,
        title: MyText(
          yourtext: "Sahara Music",
          fontFamily: "EBGaramond",
          fontStyle: FontStyle.italic,
          textColor: MyColor.darkMode,
          fontSize: 24.sp,
          fontWeight: FontWeight.normal,
        ),
      ),
      body: SafeArea(
        child: Expanded(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    Container(
                      height: 530.h,
                      width: 390.w,
                      decoration: BoxDecoration(color: Colors.grey),
                      child: Image.asset(
                        "images/Screenshot 2026-04-16 121622.png",
                        fit: BoxFit.cover,
                      ),
                    ),

                    Positioned(
                      top: 330.h,
                      child: Container(
                        height: 0.h,
                        width: 390.w,
                        decoration: BoxDecoration(
                          color: Colors.black.withAlpha(0),
                          boxShadow: [
                            BoxShadow(
                              blurRadius: 50,
                              spreadRadius: 100,
                              color: Colors.black.withAlpha(100),
                              offset: Offset(0.w, 82.h),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      top: 332.h,
                      left: 24.w,
                      child: Container(
                        height: 26.h,
                        width: 130.w,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: MyColor.darkMode,
                            width: 1.w,
                          ),
                          color: MyColor.darkMode.withAlpha(150),
                          borderRadius: BorderRadius.circular(9999),
                        ),
                        child: Center(
                          child: MyText(
                            yourtext: "AVAILABEL NOW",
                            fontFamily: "Manrope",
                            fontStyle: FontStyle.normal,
                            textColor: MyColor.darkMode,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      top: 372.h,
                      left: 24.w,
                      child: Container(
                        width: 320.w,
                        height: 140.h,
                        child: MyText(
                          yourtext: "Italian Master Cello",
                          fontFamily: "EBGaramond",
                          fontStyle: FontStyle.normal,
                          textColor: MyColor.ThirdTextColor,
                          fontSize: 48,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                    ),
                  ],
                ),
                Container(
                  margin: EdgeInsets.only(top: 24.h, left: 24.w, right: 24.w),
                  child: MyText(
                    yourtext: "Curated Excellence",
                    fontFamily: "EBGaramond",
                    fontStyle: FontStyle.italic,
                    textColor: MyColor.ThirdTextColor,
                    fontSize: 30,
                    fontWeight: FontWeight.normal,
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(top: 14.h, left: 24.w, right: 24.w),
                  child: MyText(
                    yourtext:
                        "Experience the rich, warm tones of our Italian Master Cello. Crafted by renowned luthiers, this instrument offers unparalleled sound quality and playability. Perfect for both professional performances and passionate practice sessions.",
                    fontFamily: "Manrope",
                    fontStyle: FontStyle.normal,
                    textColor: MyColor.secondTextColor,
                    fontSize: 14,
                    fontWeight: FontWeight.normal,
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    moreInfo(
                      title: "ORIGIN",
                      description: "Cremona, Italy (1784)",
                      icon: Icons.access_time_rounded,
                    ),
                    SizedBox(width: 16.w),
                    moreInfo(
                      title: "CONDITION",
                      description: "Museum \nGrade",
                      icon: Icons.check_circle_outlined,
                    ),
                  ],
                ),

                Container(
                  margin: EdgeInsets.only(top: 24.h, left: 24.w, right: 24.w),
                  child: MyText(
                    yourtext: "Terms & Conditions",
                    fontFamily: "EBGaramond",
                    fontStyle: FontStyle.normal,
                    textColor: MyColor.ThirdTextColor,
                    fontSize: 30,
                    fontWeight: FontWeight.normal,
                  ),
                ),
                Center(
                  child: Container(
                    margin: EdgeInsets.only(top: 14.h, left: 24.w, right: 24.w),
                    height: 1.h,
                    width: 340.w,
                    color: MyColor.secondTextColor.withAlpha(150),
                  ),
                ),
                Terms(
                  title: "Premium Insurance",
                  description:
                      "Full coverage for accidental damage and environmental wear included in the daily rate.",
                  icon: Icons.shield_outlined,
                ),

                Terms(
                  title: "Bi-Weekly Maintenance",
                  description:
                      "Complimentary bridge adjustment and string replacement by our in-house luthiers.",
                  icon: Icons.build_outlined,
                ),
                Terms(
                  title: "Secure Delivery",
                  description:
                      "Temperature-controlled white-glove shipping worldwide with custom carbon fiber flight case.",
                  icon: Icons.local_shipping_outlined,
                ),
                Container(
                  margin: EdgeInsets.only(top: 24.h, left: 24.w, right: 24.w),
                  width: 342.w,
                  height: 560.h,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: MyColor.darkMode.withAlpha(80),
                      width: 1.w,
                    ),
                    borderRadius: BorderRadius.circular(12.r),
                    color: MyColor.darkMode.withAlpha(20),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      Container(
                        margin: EdgeInsets.only(
                          top: 32.h,
                          left: 32.w,
                          right: 32.w,
                        ),
                        child: MyText(
                          yourtext: "RENTAL INVESTMENT",
                          fontFamily: "Manrope",
                          fontStyle: FontStyle.normal,
                          textColor: MyColor.secondTextColor,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(
                          top: 8.h,
                          left: 32.w,
                          right: 32.w,
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Container(
                              child: MyText(
                                yourtext: "\$500",
                                fontFamily: "Manrope",
                                fontStyle: FontStyle.normal,
                                textColor: MyColor.ThirdTextColor,
                                fontSize: 48.sp,
                                fontWeight: FontWeight.normal,
                              ),
                            ),
                            Container(
                              margin: EdgeInsets.only(
                                top: 18.h,
                                left: 8.w,
                                right: 8.w,
                              ),
                              child: MyText(
                                yourtext: "/ DAY",
                                fontFamily: "Manrope",
                                fontStyle: FontStyle.normal,
                                textColor: MyColor.secondTextColor,
                                fontSize: 18.sp,
                                fontWeight: FontWeight.normal,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(
                          top: 32.h,
                          left: 32.w,
                          right: 32.w,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            MyText(
                              yourtext: "Minimum Duration",
                              fontFamily: "MAnrope",
                              fontStyle: FontStyle.normal,
                              textColor: MyColor.secondTextColor,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.normal,
                            ),
                            MyText(
                              yourtext: "3 Days",
                              fontFamily: "MAnrope",
                              fontStyle: FontStyle.normal,
                              textColor: MyColor.ThirdTextColor,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.normal,
                            ),
                          ],
                        ),
                      ),
                      Center(
                        child: Container(
                          margin: EdgeInsets.only(
                            top: 14.h,
                            left: 24.w,
                            right: 24.w,
                          ),
                          height: 1.h,
                          width: 340.w,
                          color: MyColor.secondTextColor.withAlpha(100),
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(
                          top: 32.h,
                          left: 32.w,
                          right: 32.w,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            MyText(
                              yourtext: "Security Deposit",
                              fontFamily: "MAnrope",
                              fontStyle: FontStyle.normal,
                              textColor: MyColor.secondTextColor,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.normal,
                            ),
                            MyText(
                              yourtext: "\$2,500,00",
                              fontFamily: "MAnrope",
                              fontStyle: FontStyle.normal,
                              textColor: MyColor.ThirdTextColor,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.normal,
                            ),
                          ],
                        ),
                      ),
                      Center(
                        child: Container(
                          margin: EdgeInsets.only(
                            top: 14.h,
                            left: 24.w,
                            right: 24.w,
                          ),
                          height: 1.h,
                          width: 340.w,
                          color: MyColor.secondTextColor.withAlpha(100),
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(
                          top: 32.h,
                          left: 32.w,
                          right: 32.w,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            MyText(
                              yourtext: "Booking Fee",
                              fontFamily: "MAnrope",
                              fontStyle: FontStyle.normal,
                              textColor: MyColor.secondTextColor,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.normal,
                            ),
                            MyText(
                              yourtext: "Included",
                              fontFamily: "MAnrope",
                              fontStyle: FontStyle.normal,
                              textColor: MyColor.ThirdTextColor,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.normal,
                            ),
                          ],
                        ),
                      ),

                      Container(
                        margin: EdgeInsets.only(
                          top: 32.h,
                          left: 32.w,
                          right: 32.w,
                        ),
                        child: buttonHelper(
                          high: 60.h,
                          width: 276.w,
                          color: MyColor.darkMode,
                          text: "ADD TO CART",
                          textsize: 14.sp,
                          BorderColor: MyColor.darkMode,
                          textcolor: MyColor.ThirdTextColor,
                          onPressed: () {},
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(
                          top: 32.h,
                          left: 32.w,
                          right: 32.w,
                        ),
                        child: buttonHelper(
                          high: 60.h,
                          width: 276.w,
                          color: MyColor.mainColor,
                          text: "Schedule Viewing",
                          textsize: 14.sp,
                          BorderColor: MyColor.secondTextColor,
                          textcolor: MyColor.ThirdTextColor,
                          onPressed: () {},
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class moreInfo extends StatelessWidget {
  final IconData? icon;
  final String? title;
  final String? description;
  const moreInfo({super.key, this.icon, this.title, this.description});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(top: 32.h, left: 24.w, right: 24.w),
      margin: EdgeInsets.only(top: 32.h),

      height: 163.h,
      width: 160.w,
      decoration: BoxDecoration(
        border: Border.all(color: MyColor.darkMode.withAlpha(80), width: 1.w),
        borderRadius: BorderRadius.circular(12.r),
        color: MyColor.darkMode.withAlpha(20),
      ),
      child: Column(
        spacing: 2.h,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 30.sp, color: MyColor.darkMode.withAlpha(200)),
          SizedBox(height: 6.h),

          MyText(
            yourtext: "$title",
            fontFamily: 'Manrope',
            fontStyle: FontStyle.normal,
            textColor: MyColor.secondTextColor,
            fontSize: 12.sp,
            fontWeight: FontWeight.normal,
          ),
          MyText(
            yourtext: "$description",
            fontFamily: 'Manrope',
            fontStyle: FontStyle.normal,
            textColor: MyColor.ThirdTextColor,
            fontSize: 12.sp,
            fontWeight: FontWeight.normal,
          ),
        ],
      ),
    );
  }
}

class Terms extends StatelessWidget {
  final IconData? icon;
  final String? title;
  final String? description;
  const Terms({super.key, this.icon, this.title, this.description});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 14.h, left: 24.w, right: 24.w),
      child: Column(
        spacing: 2.h,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 8.h,
            children: [
              Icon(icon, size: 30.sp, color: MyColor.darkMode.withAlpha(200)),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 2.h,
                children: [
                  MyText(
                    yourtext: "$title",
                    fontFamily: 'Manrope',
                    fontStyle: FontStyle.normal,
                    textColor: MyColor.ThirdTextColor,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.normal,
                  ),
                  Container(
                    width: 300.w,
                    height: 68.h,
                    child: MyText(
                      yourtext: "$description",
                      fontFamily: 'Manrope',
                      fontStyle: FontStyle.normal,
                      textColor: MyColor.secondTextColor,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
