import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/state_manager.dart';
import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Components/MyText.dart';
import 'package:ouron/Components/button_helper.dart';
import 'package:ouron/Components/secureTextForm.dart';
import 'package:ouron/Components/textFormField.dart';
import 'package:ouron/Controller/Register_Controller.dart';
import 'package:ouron/view/Rental.dart';

RegisterController registerController = Get.put(RegisterController());

class Register extends StatelessWidget {
  const Register({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyColor.mainColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Container(
            width: 390.w,
            height: 1100.h,
            color: MyColor.mainColor,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  margin: EdgeInsets.only(top: 32.h, left: 32.w, right: 32.w),
                  child: MyText(
                    yourtext: "Symphony",
                    fontFamily: "Manrope",
                    fontStyle: FontStyle.italic,
                    textColor: MyColor.darkMode,
                    fontSize: 48.sp,
                    fontWeight: FontWeight.w100,
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(top: 12.h, left: 32.w, right: 32.w),
                  child: MyText(
                    yourtext: "THE ARTISAN'S INSTRUMENT EXCHANGE",
                    fontFamily: "Manrope",
                    fontStyle: FontStyle.normal,
                    textColor: MyColor.secondTextColor,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.normal,
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(top: 48.h, left: 32.w, right: 32.w),
                  child: MyText(
                    yourtext: "Create Account",
                    fontFamily: "EBGaramond",
                    fontStyle: FontStyle.normal,
                    textColor: MyColor.ThirdTextColor,
                    fontSize: 30.sp,
                    fontWeight: FontWeight.w100,
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(top: 8.h, left: 32.w, right: 32.w),
                  child: MyText(
                    yourtext:
                        "Join a global community of master musicians and \n collectors",
                    fontFamily: "Manrope",
                    fontStyle: FontStyle.normal,
                    textColor: MyColor.secondTextColor,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.normal,
                  ),
                ),

                Container(
                  margin: EdgeInsets.only(top: 32.h, left: 32.w, right: 32.w),
                  child: MyText(
                    yourtext: "FULL NAME",
                    fontFamily: "Manrope",
                    fontStyle: FontStyle.normal,
                    textColor: MyColor.secondTextColor,
                    fontSize: 10.sp,
                    fontWeight: FontWeight.normal,
                  ),
                ),
                GetBuilder<RegisterController>(
                  init: RegisterController(),
                  builder: (RegisterController) {
                    return Container(
                      margin: EdgeInsets.only(
                        top: 8.h,
                        left: 30.w,
                        right: 30.w,
                      ),
                      child: textFormField(
                        hint: "ADAM SMITH",
                        controller: RegisterController.controllerFullName,
                        key1: RegisterController.keyFullName,
                        fontSize: 14.sp,
                        height: 58.h,
                        width: 326.w,
                      ),
                    );
                  },
                ),

                Container(
                  margin: EdgeInsets.only(top: 32.h, left: 32.w, right: 32.w),
                  child: MyText(
                    yourtext: "EMAIL ADDRESS",
                    fontFamily: "Manrope",
                    fontStyle: FontStyle.normal,
                    textColor: MyColor.secondTextColor,
                    fontSize: 10.sp,
                    fontWeight: FontWeight.normal,
                  ),
                ),
                GetBuilder<RegisterController>(
                  init: RegisterController(),
                  builder: (RegisterController) {
                    return Container(
                      margin: EdgeInsets.only(
                        top: 8.h,
                        left: 30.w,
                        right: 30.w,
                      ),
                      child: textFormField(
                        hint: "maestro@symphony.com",
                        controller: RegisterController.controllerEmail,
                        key1: RegisterController.keyEmail,
                        fontSize: 14.sp,
                        height: 58.h,
                        width: 326.w,
                      ),
                    );
                  },
                ),

                Container(
                  margin: EdgeInsets.only(top: 32.h, left: 32.w, right: 32.w),
                  child: MyText(
                    yourtext: "PASSWORD",
                    fontFamily: "Manrope",
                    fontStyle: FontStyle.normal,
                    textColor: MyColor.secondTextColor,
                    fontSize: 10.sp,
                    fontWeight: FontWeight.normal,
                  ),
                ),
                GetBuilder<RegisterController>(
                  init: RegisterController(),
                  builder: (RegisterController) {
                    return Container(
                      margin: EdgeInsets.only(
                        top: 8.h,
                        left: 30.w,
                        right: 30.w,
                      ),
                      child: SecureTextForm(
                        hint: "* * * * * * * * * * *",
                        controller: RegisterController.controllerPassword,
                        key1: RegisterController.keyPassword,
                        fontSize: 14.sp,
                        height: 58.h,
                        width: 326.w,
                      ),
                    );
                  },
                ),

                Container(
                  margin: EdgeInsets.only(top: 16.h, left: 24.w, right: 24.w),
                  child: TextButton(
                    onPressed: () {},
                    child: MyText(
                      yourtext:
                          'Add a personal photo and a photo of your ID card',
                      fontFamily: 'Manrope',
                      fontStyle: FontStyle.normal,
                      textColor: MyColor.darkMode,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                ),

                GetBuilder<RegisterController>(
                  init: RegisterController(),
                  builder: (RegisterController) {
                    return Container(
                      margin: EdgeInsets.only(top: 20.h, left: 24.w),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Checkbox(
                            activeColor: MyColor.darkMode,
                            value: RegisterController.RulesChecked,
                            onChanged: (value) {
                              RegisterController.onRulesCheckedChanged(value);
                            },
                          ),
                          MyText(
                            yourtext: "I agree to the",
                            fontFamily: "Manrope",
                            fontStyle: FontStyle.normal,
                            textColor: MyColor.secondTextColor,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.normal,
                          ),
                          TextButton(
                            onPressed: () {},
                            child: MyText(
                              yourtext: "Terms of Service",
                              fontFamily: "Manrope",
                              fontStyle: FontStyle.normal,
                              textColor: MyColor.darkMode,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.normal,
                            ),
                          ),
                          MyText(
                            yourtext: "and",
                            fontFamily: "Manrope",
                            fontStyle: FontStyle.normal,
                            textColor: MyColor.secondTextColor,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.normal,
                          ),
                          TextButton(
                            onPressed: () {},
                            child: MyText(
                              yourtext: "Privacy Policy",
                              fontFamily: "Manrope",
                              fontStyle: FontStyle.normal,
                              textColor: MyColor.darkMode,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.normal,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),

                Container(
                  margin: EdgeInsets.only(top: 32.h, left: 30.w, right: 30.w),
                  child: buttonHelper(
                    high: 60.h,
                    width: 326.w,
                    color: MyColor.darkMode,
                    text: "CREATE ACCOUNT",
                    textsize: 14.sp,
                    BorderColor: MyColor.darkMode,
                    textcolor: MyColor.ThirdTextColor,
                    onPressed: () {
                      Get.to(Rental());
                    },
                  ),
                ),

                Container(
                  margin: EdgeInsets.only(top: 32.h, left: 32.w, right: 32.w),
                  child: Row(
                    spacing: 8.w,
                    children: [
                      Container(
                        width: 120.w,
                        height: 1.h,
                        color: MyColor.secondTextColor,
                      ),
                      Container(
                        child: MyText(
                          yourtext: "OR JOIN WITH",
                          fontFamily: "Manrope",
                          fontStyle: FontStyle.normal,
                          textColor: MyColor.secondTextColor,
                          fontSize: 10.sp,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                      Container(
                        width: 120.w,
                        height: 1.h,
                        color: MyColor.secondTextColor,
                      ),
                    ],
                  ),
                ),

                Container(
                  margin: EdgeInsets.only(top: 32.h, left: 30.w, right: 32.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      buttonHelper(
                        high: 46.h,
                        width: 149.w,
                        color: Colors.black,
                        text: "GOOGLE",
                        textsize: 14.sp,
                        BorderColor: MyColor.secondTextColor,
                        textcolor: MyColor.secondTextColor,
                        onPressed: () {},
                      ),
                      buttonHelper(
                        high: 46.h,
                        width: 149.w,
                        color: Colors.black,
                        text: "FACEBOOK",
                        textsize: 14.sp,
                        BorderColor: MyColor.secondTextColor,
                        textcolor: MyColor.secondTextColor,
                        onPressed: () {},
                      ),
                    ],
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(top: 16.h, left: 96.w, right: 89.w),
                  child: Row(
                    children: [
                      Container(
                        child: MyText(
                          yourtext: "Alrady have an account?",
                          fontFamily: "Manrope",
                          fontStyle: FontStyle.normal,
                          textColor: MyColor.secondTextColor,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                      TextButton(
                        onPressed: () {},
                        child: MyText(
                          yourtext: "Sign In",
                          fontFamily: "Manrope",
                          fontStyle: FontStyle.normal,
                          textColor: MyColor.darkMode,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.normal,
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
