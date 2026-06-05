import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart'; // ✅ استدعاء مكتبة GetX
import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Components/MyText.dart';
import 'package:ouron/Components/button_helper.dart';
import 'package:ouron/Components/textFormField.dart';
import 'package:ouron/Controller/ShopController.dart'; // ✅ استدعاء الكنترولر

class Textformfieldforhomepage extends StatefulWidget {
  const Textformfieldforhomepage({super.key});

  @override
  State<Textformfieldforhomepage> createState() =>
      _TextformfieldforhomepageState();
}

TextEditingController forHighPrice = TextEditingController();
GlobalKey<FormState> key1 = GlobalKey<FormState>();
TextEditingController forLowPrice = TextEditingController();
GlobalKey<FormState> key2 = GlobalKey<FormState>();

class _TextformfieldforhomepageState extends State<Textformfieldforhomepage> {
  // ✅ تعريف الكنترولر هون جوا الـ State لحتى نقدر نستخدمه
  final ShopController shopController = Get.find<ShopController>();
  RangeValues myRange = const RangeValues(1200.0, 3000.0);
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 23.h),
      height: 62.h,
      width: 342.w,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(12.r)),
        color: MyColor.textFormFieldForHomePageInDark,
      ),
      child: TextFormField(
        keyboardType: TextInputType.text,
        style: TextStyle(
          color: Colors
              .white, // لون الكلام اللي عم ينكتب (مثلاً أبيض ليناسب الدارك مود)
          fontSize: 16.sp, // حجم الخط
          fontFamily: "Manrope", // فيك تغير نوع الخط كمان
          fontWeight: FontWeight.w600, // سماكة الخط
        ),
        onChanged: (value) {
          // ✅ السحر هون: كل ما يكتب حرف، منبعته للكنترولر ليفلتر
          shopController.searchInstruments(value);
        },
        decoration: InputDecoration(
          border: InputBorder.none,
          hint: Container(
            margin: EdgeInsets.only(top: 12.h),
            child: MyText(
              yourtext: "Find your sound...",
              fontFamily: "Manrope",
              fontStyle: FontStyle.normal,
              textColor: Color(0xff57534E),
              fontSize: 14.sp,
              fontWeight: FontWeight.w800,
            ),
          ),
          hintStyle: TextStyle(),
          prefixIcon: Container(
            margin: EdgeInsets.only(top: 10.h),
            child: Icon(Icons.search, size: 24.r, color: MyColor.darkMode),
          ),
          suffixIcon: Container(
            margin: EdgeInsets.only(top: 5.h),
            child: IconButton(
              icon: Icon(
                Icons.format_list_bulleted_rounded,
                color: Colors.amber,
              ),
              onPressed: () {
                Future.delayed(const Duration(milliseconds: 300), () {
                  Get.defaultDialog(
                    backgroundColor: MyColor.colorForBackGroundGialogInDark,

                    title: "",
                    // 2. منلغي المسافة الفاضية تبع التايتل القديم مشان ما ياخد مساحة عالفاضي
                    titlePadding: EdgeInsets.zero,
                    content: StatefulBuilder(
                      builder: (context, myState) => Container(
                        // color: MyColor.colorForBackGroundGialogInDark,
                        height: 400.h,
                        width: 358.w,
                        child: SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Container(
                                        padding: EdgeInsets.only(
                                          left: 16.w,
                                          top: 0,
                                          bottom: 16,
                                        ),
                                        child: MyText(
                                          yourtext: 'Filter Collection',
                                          fontFamily: "EB Garamond",
                                          fontStyle: FontStyle.normal,
                                          textColor: MyColor
                                              .colorForTextInGialogInDark,
                                          fontSize: 30.sp,
                                          fontWeight: FontWeight.w300,
                                        ),
                                      ),
                                      Container(
                                        margin: EdgeInsets.only(
                                          left: 30.w,
                                          bottom: 16.h,
                                        ),
                                        height: 35,
                                        width: 35,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.all(
                                            Radius.circular(40.r),
                                          ),
                                          color: MyColor
                                              .colorForContainerCancelIconInGialogInDark,
                                        ),
                                        child: IconButton(
                                          onPressed: () {
                                            Get.back();
                                          },
                                          icon: Icon(
                                            Icons.close,
                                            color: Color(0xff78706A),
                                            size: 20.r,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              SizedBox(
                                width: double.infinity,
                                child: Divider(
                                  color: Colors.grey,
                                  thickness: 1.h,
                                ),
                              ),
                              SizedBox(height: 10.h),
                              Container(
                                margin: EdgeInsets.only(left: 16.w),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    MyText(
                                      yourtext: "PRICE RANGE",
                                      fontFamily: "Manrope",
                                      fontStyle: FontStyle.normal,
                                      textColor:
                                          MyColor.colorForTextInGialogInDark,
                                      fontSize: 20.sp,
                                      fontWeight: FontWeight.w300,
                                    ),

                                    SizedBox(height: 30.h),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        MyText(
                                          yourtext: "Least Price :",
                                          fontFamily: "EB Garamond",
                                          fontStyle: FontStyle.normal,
                                          textColor: MyColor
                                              .colorForTextInGialogInDark,
                                          fontSize: 24.sp,
                                          fontWeight: FontWeight(1),
                                        ),
                                        SizedBox(width: 55.w),
                                        MyText(
                                          yourtext: "230\$",
                                          fontFamily: "EB Garamond",
                                          fontStyle: FontStyle.italic,
                                          textColor: MyColor
                                              .colorForTextInGialogInDark,
                                          fontSize: 24.sp,
                                          fontWeight: FontWeight(1),
                                        ),
                                      ],
                                    ),

                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        MyText(
                                          yourtext: "Highest Price :",
                                          fontFamily: "EB Garamond",
                                          fontStyle: FontStyle.normal,
                                          textColor: MyColor
                                              .colorForTextInGialogInDark,
                                          fontSize: 24.sp,
                                          fontWeight: FontWeight(1),
                                        ),
                                        SizedBox(width: 30.w),
                                        MyText(
                                          yourtext: "230\$",
                                          fontFamily: "EB Garamond",
                                          fontStyle: FontStyle.italic,
                                          textColor: MyColor
                                              .colorForTextInGialogInDark,
                                          fontSize: 24.sp,
                                          fontWeight: FontWeight(1),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 30.h),
                                    SliderTheme(
                                      data: SliderThemeData(
                                        activeTrackColor: const Color.fromARGB(
                                          255,
                                          187,
                                          145,
                                          8,
                                        ),
                                        // لون الخط خارج النقطتين
                                        inactiveTrackColor: Colors.grey
                                            .withOpacity(0.3),
                                        // لون النقطتين (الدوائر)
                                        thumbColor: const Color(0xffD4AF37),
                                        // حجم الخط الساحب
                                        trackHeight: 4.h,
                                        // إخفاء الدائرة اللي بتظهر لما تضغط على النقطة (عشان يطلع أنظف متل الصورة)
                                        overlayShape:
                                            SliderComponentShape.noOverlay,
                                      ),
                                      child: RangeSlider(
                                        min: 0.0,
                                        max: 4000.0,
                                        values: myRange,
                                        onChanged: (RangeValues value) {
                                          myState(() {
                                            myRange = value;
                                          });
                                        },
                                      ),
                                    ),

                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        MyText(
                                          yourtext:
                                              "\$${myRange.start.toInt()}",
                                          fontFamily: "EBGaramond",
                                          fontStyle: FontStyle.normal,
                                          textColor: const Color.fromARGB(
                                            255,
                                            187,
                                            145,
                                            8,
                                          ),
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight(1),
                                        ),
                                        MyText(
                                          yourtext: "\$${myRange.end.toInt()}",
                                          fontFamily: "EBGaramond",
                                          fontStyle: FontStyle.normal,
                                          textColor: const Color.fromARGB(
                                            255,
                                            187,
                                            145,
                                            8,
                                          ),
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight(1),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 30.h),
                                    InkWell(
                                      onTap: () {
                                        Get.back();
                                      },
                                      child: Container(
                                        margin: EdgeInsets.only(right: 16.w),
                                        child: buttonHelper(
                                          high: 60.h,
                                          width: 270.h,
                                          color: const Color.fromARGB(
                                            255,
                                            187,
                                            145,
                                            8,
                                          ),
                                          text: 'SHOW RESULTS',
                                          textsize: 14.r,
                                          BorderColor: const Color(0xffD4AF37),
                                          textcolor: Colors.white,
                                        ),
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
                });
              },
            ),
          ),
        ),
      ),
    );
  }
}
