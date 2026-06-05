import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Components/MyText.dart';
import 'package:ouron/Components/textFormField.dart';
import 'package:ouron/Controller/LocalTranslation.dart';
import 'package:ouron/Controller/SettingsController.dart';

GetxController settingsController = Get.put(SettingsController());

class Settings extends StatelessWidget {
  const Settings({super.key});

  @override
  Widget build(BuildContext context) {
    Localtranslation localtranslation = Get.find<Localtranslation>();
    return Scaffold(
      appBar: AppBar(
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
      body: Container(
        margin: EdgeInsets.only(top: 24.h, left: 24.w, right: 24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Container(
              padding: EdgeInsets.only(top: 24.h),
              width: 342.w,
              height: 130.h,
              decoration: BoxDecoration(
                color: MyColor.CardColor.withValues(
                  blue: 0.15,
                  green: 0.15,
                  red: 0.15,
                ),
                borderRadius: BorderRadius.all(Radius.circular(12.r)),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 24.w,
                children: [
                  Container(
                    margin: EdgeInsets.only(left: 24.w),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: MyColor.ThirdTextColor,
                    ),
                    width: 80.w,
                    height: 80.h,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      MyText(
                        yourtext: "User Name",
                        fontFamily: "EBGaramond",
                        fontStyle: FontStyle.normal,
                        textColor: MyColor.ThirdTextColor,
                        fontSize: 30.sp,
                        fontWeight: FontWeight.normal,
                      ),
                      MyText(
                        yourtext: "email@example.com",
                        fontFamily: "Manrope",
                        fontStyle: FontStyle.normal,
                        textColor: MyColor.secondTextColor,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.normal,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 48.h),
            MyText(
              yourtext: 'Security & Access',
              fontFamily: 'EBGaramond',
              fontStyle: FontStyle.normal,
              textColor: MyColor.darkMode,
              fontSize: 20.sp,
              fontWeight: FontWeight.normal,
            ),
            SizedBox(height: 16.h),
            SettingButtonHelper(
              ontap: () {
                showDialog(
                  context: context,
                  builder: (context) => GetBuilder<SettingsController>(
                    init: SettingsController(),
                    builder: (controller) => Center(
                      child: Material(
                        type: MaterialType.transparency,
                        child: Container(
                          width: 340.w,
                          height: 400.h,
                          decoration: BoxDecoration(
                            color: MyColor.CardColor,

                            borderRadius: BorderRadius.all(
                              Radius.circular(12.r),
                            ),
                          ),
                          child: Container(
                            margin: EdgeInsets.all(24.r),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                MyText(
                                  yourtext: 'Enter your current password',
                                  fontFamily: 'EBGaramond',
                                  fontStyle: FontStyle.normal,
                                  textColor: MyColor.darkMode,
                                  fontSize: 20.sp,
                                  fontWeight: FontWeight.normal,
                                ),
                                SizedBox(height: 16.h),
                                textFormField(
                                  hint: 'current password',
                                  key1: controller.currentPasswordKey,
                                  fontSize: 12.sp,
                                  height: 64.h,
                                  width: 300.w,
                                  color: MyColor.secondTextColor,
                                  controller:
                                      controller.currentPasswordController,
                                ),
                                SizedBox(height: 24.h),
                                MyText(
                                  yourtext: 'Enter your new password',
                                  fontFamily: 'EBGaramond',
                                  fontStyle: FontStyle.normal,
                                  textColor: MyColor.darkMode,
                                  fontSize: 20.sp,
                                  fontWeight: FontWeight.normal,
                                ),
                                SizedBox(height: 16.h),
                                textFormField(
                                  hint: 'new password',
                                  key1: controller.newPasswordKey,
                                  fontSize: 12.sp,
                                  height: 64.h,
                                  width: 300.w,
                                  color: MyColor.secondTextColor,
                                  controller: controller.newPasswordController,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
              icon: Icon(
                Icons.lock_clock_outlined,
                color: MyColor.darkMode,
                size: 20.sp,
              ),
              text: "Change Password",
              tile: "Change",
            ),
            SizedBox(height: 8.h),
            SettingButtonHelper(
              ontap: () {},
              icon: Icon(
                Icons.safety_check_outlined,
                color: MyColor.darkMode,
                size: 20.sp,
              ),
              text: "Confirm Your Account",
              tile: "not Confirmed",
            ),
            SizedBox(height: 32.h),
            MyText(
              yourtext: 'App Preferences',
              fontFamily: 'EBGaramond',
              fontStyle: FontStyle.normal,
              textColor: MyColor.darkMode,
              fontSize: 20.sp,
              fontWeight: FontWeight.normal,
            ),
            SizedBox(height: 16.h),

            SettingButtonHelper(
              ontap: () {},
              icon: Icon(
                Icons.language_outlined,
                color: MyColor.darkMode,
                size: 20.sp,
              ),
              text: "App Language",
              tile: "English",
            ),
            SizedBox(height: 8.h),

            SettingButtonHelper(
              ontap: () {},
              icon: Icon(
                Icons.dark_mode_outlined,
                color: MyColor.darkMode,
                size: 20.sp,
              ),
              text: "Theme",
              tile: "Dark",
            ),
            SizedBox(height: 32.h),
            MyText(
              yourtext: 'Support',
              fontFamily: 'EBGaramond',
              fontStyle: FontStyle.normal,
              textColor: MyColor.darkMode,
              fontSize: 20.sp,
              fontWeight: FontWeight.normal,
            ),
            SizedBox(height: 16.h),
            InkWell(onTap: () {localtranslation.changeLanguages("en");}, 
              child: Text(
                "english:",
                style: TextStyle(
                  fontFamily: 'Manrope',
                  fontStyle: FontStyle.normal,
                  color: MyColor.secondTextColor,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.normal,
                ),
              ),
            ),
            SizedBox(height: 20.h),

            InkWell(onTap: () {localtranslation.changeLanguages("ar");}, 
              child: Text(
                "arabic:",
                style: TextStyle(
                  fontFamily: 'Manrope',
                  fontStyle: FontStyle.normal,
                  color: MyColor.secondTextColor,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.normal,
                ),
              ),
            ),
            SettingButtonHelper(
              ontap: () {},
              icon: Icon(
                Icons.email_outlined,
                color: MyColor.darkMode,
                size: 20.sp,
              ),
              text: "Contact Us",
              tile: "",
            ),
          ],
        ),
      ),
    );
  }
}

class SettingButtonHelper extends StatelessWidget {
  final Icon icon;
  final String text;
  final String tile;
  final VoidCallback ontap;
  const SettingButtonHelper({
    super.key,
    required this.icon,
    required this.text,
    required this.tile,
    required this.ontap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: ontap,
      child: Container(
        width: double.infinity,
        height: 60.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(12.r)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              spacing: 24.w,
              children: [
                Container(child: icon),

                MyText(
                  yourtext: text,
                  fontFamily: "Manrope",
                  fontStyle: FontStyle.normal,
                  textColor: MyColor.ThirdTextColor,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.normal,
                ),
              ],
            ),
            MyText(
              yourtext: tile,
              fontFamily: "Manrope",
              fontStyle: FontStyle.normal,
              textColor: MyColor.secondTextColor,
              fontSize: 14.sp,
              fontWeight: FontWeight.normal,
            ),
          ],
        ),
      ),
    );
  }
}
