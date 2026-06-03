import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Components/MyText.dart';
import 'package:ouron/Components/button_helper.dart';
import 'package:ouron/view/SellerProfile.dart';

class Shopdetails extends StatelessWidget {
  const Shopdetails({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        bottomNavigationBar: NavigationBarTheme(
          data: NavigationBarThemeData(
            elevation: 100,
            height: 103.h,
            shadowColor: MyColor.secondTextColor,
          ),
          child: Container(
            margin: EdgeInsets.only(
              left: 23.w,
              right: 23.w,
              top: 16.h,
              bottom: 8.h,
            ),
            child: Row(
              children: [
                buttonHelper(
                  high: 54.h,
                  width: 164.w,
                  color: MyColor.mainColor,
                  text: "NEGOTIATION",
                  textsize: 14.sp,
                  BorderColor: MyColor.darkMode.withAlpha(100),
                  textcolor: MyColor.darkMode,
                ),
                SizedBox(width: 16.w),
                buttonHelper(
                  high: 54.h,
                  width: 164.w,
                  color: MyColor.darkMode,
                  text: "ADD TO CART",
                  textsize: 14.sp,
                  BorderColor: MyColor.darkMode,
                  textcolor: MyColor.mainColor,
                ),
              ],
            ),
          ),
        ),
        backgroundColor: MyColor.mainColor,

        appBar: AppBar(
          actions: [
            Container(
              margin: EdgeInsets.only(right: 8.w, left: 8.w),
              child: IconButton(
                onPressed: () {},
                icon: Icon(Icons.favorite_border),
                iconSize: 24.r,
              ),
            ),
          ],
          iconTheme: IconThemeData(color: MyColor.darkMode, size: 20.sp),
          shadowColor: MyColor.darkMode,
          backgroundColor: MyColor.mainColor,
          title: MyText(
            yourtext: "Synphony",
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
                        child: Row(
                          children: [
                            Icon(Icons.star, color: MyColor.darkMode),
                            SizedBox(width: 8.w),
                            MyText(
                              yourtext: "4.5",
                              fontFamily: "Manrope",
                              fontStyle: FontStyle.normal,
                              textColor: MyColor.darkMode,
                              fontSize: 18.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ],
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
                  SizedBox(height: 24.h),
                  Row(
                    children: [
                      Container(
                        margin: EdgeInsets.only(left: 24.w),

                        height: 40.h,
                        width: 40.w,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: MyColor.darkMode,
                        ),
                      ),
                      SizedBox(width: 12.w),
                      InkWell(
                        onTap: () {
                          Get.to(Sellerprofile());
                        },
                        child: Container(
                          child: MyText(
                            yourtext: "SHARA MUSIC",
                            fontFamily: "Manrope",
                            fontStyle: FontStyle.normal,
                            textColor: MyColor.darkMode,
                            fontSize: 20.sp,
                            fontWeight: FontWeight.normal,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 48.h),
                  Container(
                    margin: EdgeInsets.only(left: 24.w),

                    child: MyText(
                      yourtext: "INVESTMENT VALUE",
                      fontFamily: "Mnrope",
                      fontStyle: FontStyle.normal,
                      textColor: MyColor.secondTextColor,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                  SizedBox(height: 16.h),
                  Container(
                    margin: EdgeInsets.only(left: 24.w),

                    child: MyText(
                      yourtext: "\$ 4,250.00",
                      fontFamily: "Mnrope",
                      fontStyle: FontStyle.normal,
                      textColor: MyColor.ThirdTextColor,
                      fontSize: 36.sp,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                  SizedBox(height: 84.h),
                  Container(
                    margin: EdgeInsets.only(left: 24.w),

                    child: MyText(
                      yourtext: "Description",
                      fontFamily: "EBGaramond",
                      fontStyle: FontStyle.normal,
                      textColor: MyColor.ThirdTextColor,
                      fontSize: 30.sp,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.only(left: 24.w, top: 16.h),
                    child: Row(
                      children: [
                        Container(
                          width: 0.5.w,
                          height: 309.h,
                          color: MyColor.darkMode,
                        ),
                        Container(
                          width: 293.w,
                          height: 309.h,
                          margin: EdgeInsets.only(left: 24.w, right: 24.w),
                          child: MyText(
                            yourtext:
                                "Forged in the golden era of Cremonese lutherie, this instrument carries the whispers of three centuries. Each stroke of the bow awakens a resonance that bridged the gap between the divine and the terrestrial, offering a tonal palette as rich as the history it embodies.",
                            fontFamily: "Manrope",
                            fontStyle: FontStyle.normal,
                            textColor: MyColor.secondTextColor,
                            fontSize: 20.sp,
                            fontWeight: FontWeight.w200,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.only(left: 24.w, top: 48.h),
                    width: 342.w,
                    height: 320.h,
                    color: Colors.grey,
                  ),
                  SizedBox(height: 48.h),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
