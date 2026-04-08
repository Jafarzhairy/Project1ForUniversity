import 'package:flutter/material.dart';
import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Components/MyText.dart';
import 'package:ouron/Components/secureTextForm.dart';
import 'package:ouron/Components/textFormField.dart';
import 'package:ouron/main.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Log_In extends StatefulWidget {
  const Log_In({super.key});

  @override
  State<Log_In> createState() => _Log_InState();
}

GlobalKey<FormState> keyEmail = GlobalKey();
TextEditingController controllerEmail = TextEditingController();

GlobalKey<FormState> keyPassword = GlobalKey();
TextEditingController controllerPassword = TextEditingController();

class _Log_InState extends State<Log_In> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          color: Color(0xff0C0A09),
          height: 853.3333333333334.h,
          width: double.infinity.w,
          child: Stack(
            children: [
              Positioned(
                top: 0,
                bottom: 550,
                right: 0,
                left: 0,
                child: Container(
                  height: 100.h,
                  width: double.infinity.w,
                  decoration: BoxDecoration(
                    gradient: RadialGradient(
                      center: Alignment.topCenter,
                      radius: 2.9.r,
                      colors: [
                        Color(0xffD4AF37).withOpacity(0.2),
                        Color(0xff000000).withOpacity(0.3),
                      ],
                      stops: [0.2, 0.4],
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 20.h,
                left: 120.w,
                child: Center(
                  child: MyText(
                    yourtext: "Symphony",
                    fontFamily: "Manrope",
                    fontStyle: FontStyle.italic,
                    textColor: MyColor.darkMode,
                    fontSize: 36.sp,
                    fontWeight: FontWeight.normal,
                  ),
                ),
              ),
              Positioned(
                top: 70.h,
                left: 165.w,
                child: SizedBox(
                  width: 48,
                  child: Divider(thickness: 1.h, color: MyColor.darkMode),
                ),
              ),
              Positioned(
                top: 111.h,
                left: 90.w,
                child: Center(
                  child: MyText(
                    yourtext: "Welcome Back",
                    fontFamily: "EBGaramond",
                    fontStyle: FontStyle.normal,
                    textColor: MyColor.darkMode,
                    fontSize: 36.sp,
                    fontWeight: FontWeight.normal,
                  ),
                ),
              ),
              Positioned(
                top: 158.h,
                left: 50.w,
                child: Center(
                  child: MyText(
                    yourtext: "Log in to the world of fine instruments.",
                    fontFamily: "Manrope",
                    fontStyle: FontStyle.normal,
                    textColor: Color(0xff78706A),
                    fontSize: 16.sp,
                    fontWeight: FontWeight.normal,
                  ),
                ),
              ),

              Positioned(
                top: 200.h,
                left: 25.w,
                child: Container(
                  height: 550.h,
                  width: 340.w,
                  // margin: EdgeInsets.only(left: 30),
                  decoration: BoxDecoration(
                    color: Color(0xffD8D0C8).withOpacity(0.1),
                    borderRadius: BorderRadius.all(Radius.circular(12.r)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        margin: EdgeInsets.only(left: 37.h, top: 37),
                        child: MyText(
                          yourtext: "EMAIL ADDRESS",
                          fontFamily: "Manrope",
                          fontStyle: FontStyle.normal,
                          textColor: Color(0xffCEC6BE),
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      SizedBox(height: 10.h),
                      Container(
                        margin: EdgeInsets.only(left: 37.w),
                        child: textFormField(
                          hint: 'name@example.com',
                          controller: controllerEmail,
                          key1: keyEmail,
                          fontSize: 16,
                          height: 58.h,
                          width: 267.w,
                        ),
                      ),

                      Container(
                        margin: EdgeInsets.only(left: 37.h, top: 15.h),
                        child: Row(
                          children: [
                            MyText(
                              yourtext: "EMAIL ADDRESS",
                              fontFamily: "Manrope",
                              fontStyle: FontStyle.normal,
                              textColor: Color(0xffCEC6BE),
                              fontSize: 11.sp,
                              fontWeight: FontWeight.w400,
                            ),
                          ],
                        ),
                      ),

                      Container(
                        margin: EdgeInsets.only(left: 37.w, top: 10.h),
                        child: SecureTextForm(
                          hint: 'name@example.com',
                          controller: controllerPassword,
                          key1: keyPassword,
                          fontSize: 16.sp,
                          height: 58.h,
                          width: 267.w,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
