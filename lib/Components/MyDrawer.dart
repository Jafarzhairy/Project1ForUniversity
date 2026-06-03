import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:ouron/Components/BadyDrawer.dart';
import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Components/MyText.dart';
import 'package:ouron/Controller/ControllerAPI.dart';

class MyDrawer extends StatefulWidget {
  const MyDrawer({super.key});

  @override
  State<MyDrawer> createState() => _MyDrawerState();
}

class _MyDrawerState extends State<MyDrawer> {
  bool isArabic = true;
  bool isDarkMode = true;
  ControllerAPI controllerAPI = Get.find<ControllerAPI>();
  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: 320.w,
      backgroundColor: MyColor.drawerColorInDark,
      child: Container(
        margin: EdgeInsets.only(left: 32.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(64.r)),
                    border: Border.all(color: Color(0xffD4AF37), width: 2.w),
                  ),
                  height: 64.h,
                  width: 59.w,
                  margin: EdgeInsets.only(top: 40.h),
                  child: ClipRRect(
                    borderRadius: BorderRadiusGeometry.all(
                      Radius.circular(80.r),
                    ),
                    child: Image.asset("images/unnamed (2).jpg"),
                  ),
                ),
                Positioned(
                  top: 75,
                  left: 35,
                  child: Container(
                    height: 20,
                    width: 20,
                    decoration: BoxDecoration(
                      color: Color(0xffD4AF37),
                      borderRadius: BorderRadius.all(Radius.circular(20.r)),
                    ),
                    child: Container(
                      padding: EdgeInsets.all(2.r),
                      child: Icon(
                        Icons.star,
                        size: 15.r,
                        color: Color(0xffffffff),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Container(
              margin: EdgeInsets.only(top: 25.h),
              child: MyText(
                yourtext: "Julian Maestro",
                fontFamily: "Manrope",
                fontStyle: FontStyle.italic,
                textColor: Color(0xffD4AF37),
                fontSize: 24.sp,
                fontWeight: FontWeight(1),
              ),
            ),
            Container(
              margin: EdgeInsets.only(top: 10.h),
              child: MyText(
                yourtext: "S y m p h o n y  V i r t u o s o",
                fontFamily: "Manrope",
                fontStyle: FontStyle.normal,
                textColor: Color(0xffD4AF37).withOpacity(0.7),
                fontSize: 12.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 20.h),
            Container(margin: EdgeInsets.only(), child: BodyDrawer()),

            SizedBox(height: 20.h),
            Row(
              children: [
                Icon(Icons.language, color: Color(0xffA8A29E)),
                SizedBox(width: 10.w),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MyText(
                      yourtext: "Change Language",
                      fontFamily: "Manrope",
                      textColor: Color(0xffA8A29E),
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                      fontStyle: FontStyle.normal,
                    ),
                    Row(
                      children: [
                        MyText(
                          yourtext: "Arabic",
                          fontFamily: "Manrope",
                          textColor: Color(0xffA8A29E),
                          fontSize: 12.sp,
                          fontStyle: FontStyle.normal,
                          fontWeight: FontWeight.w600,
                        ),
                        Transform.scale(
                          scale: 0.7.r,
                          child: Switch(
                            value: isArabic,
                            onChanged: (value) {
                              setState(() {
                                isArabic = value;
                              });
                            },
                          ),
                        ),
                        MyText(
                          yourtext: "English",
                          fontFamily: "Manrope",
                          textColor: Color(0xffA8A29E),
                          fontSize: 12.sp,
                          fontStyle: FontStyle.normal,
                          fontWeight: FontWeight.w600,
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),

            SizedBox(height: 15.h),
            Row(
              children: [
                Icon(Icons.light_mode_outlined, color: Color(0xffA8A29E)),
                SizedBox(width: 10.w),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MyText(
                      yourtext: "Change Mode",
                      fontFamily: "Manrope",
                      textColor: Color(0xffA8A29E),
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                      fontStyle: FontStyle.normal,
                    ),
                    Row(
                      children: [
                        MyText(
                          yourtext: "Light",
                          fontFamily: "Manrope",
                          textColor: Color(0xffA8A29E),
                          fontSize: 12.sp,
                          fontStyle: FontStyle.normal,
                          fontWeight: FontWeight.w600,
                        ),
                        Transform.scale(
                          scale: 0.7.r,
                          child: Switch(
                            value: isDarkMode,
                            onChanged: (value) {
                              setState(() {
                                isDarkMode = value;
                              });
                            },
                          ),
                        ),
                        MyText(
                          yourtext: "Dark",
                          fontFamily: "Manrope",
                          textColor: Color(0xffA8A29E),
                          fontSize: 12.sp,
                          fontStyle: FontStyle.normal,
                          fontWeight: FontWeight.w600,
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 20.h),
            GestureDetector(
              onTap: () {
                Get.defaultDialog(
                  title: "Log Out",
                  middleText: "Are you sure you want to log out?",
                  textCancel: "No",
                  textConfirm: "Yes",
                  confirmTextColor: Colors.white,
                  onConfirm: () async {
                    Get.back();
                    await controllerAPI.Log_Out();
                    Get.offNamed("/Login");
                  },
                  onCancel: () => Get.back(),
                );
              },
              child: Row(
                children: [
                  Icon(Icons.login_outlined, color: Color(0xffA8A29E)),
                  SizedBox(width: 10.w),
                  Text("Log Out", style: TextStyle(color: Color(0xffA8A29E))),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
