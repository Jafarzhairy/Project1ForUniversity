import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
// import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_navigation/src/routes/transitions_type.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:get/state_manager.dart';
import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Components/MyText.dart';

import 'package:ouron/Components/button_helper.dart';
import 'package:ouron/Components/secureTextForm.dart';
import 'package:ouron/Components/textFormField.dart';
import 'package:ouron/Controller/ControllerAPI.dart';
import 'package:ouron/Controller/ControllerimagePicker.dart';
import 'package:ouron/Controller/Register_Controller.dart';
import 'package:ouron/Controller/SettingController/settingController.dart';
import 'package:ouron/view/Log_In.dart';
import 'package:ouron/view/Rental.dart';
import 'package:ouron/view/Sell.dart';

class Register extends StatelessWidget {
  const Register({super.key});

  @override
  Widget build(BuildContext context) {
    RegisterController registerController = Get.put(RegisterController());
    ControllerAPI controllerAPI = Get.find<ControllerAPI>();
    final screenHeight = MediaQuery.of(context).size.height;
    return GetBuilder<SettingsController1>(
      builder: (controller) => Scaffold(
        backgroundColor: MyColor.mainColor,
        body: SafeArea(
          child: Container(
            width: double.infinity,
            height: 960.h,
            color: MyColor.colorForBackGroundSell,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    margin: EdgeInsets.only(top: 16.h, left: 32.w, right: 32.w),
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
                    margin: EdgeInsets.only(top: 30.h, left: 32.w, right: 32.w),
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
                    builder: (controller) => Container(
                      margin: EdgeInsets.only(
                        top: 8.h,
                        left: 30.w,
                        right: 30.w,
                      ),
                      child: textFormField(
                        hint: "ADAM SMITH",
                        controller: controller.controllerFullName,
                        key1: controller.keyFullName,
                        fontSize: 14.sp,
                        height: 58.h,
                        width: 326.w,
                        color: MyColor.secondTextColor,
                      ),
                    ),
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
                    builder: (controller) => Container(
                      margin: EdgeInsets.only(
                        top: 8.h,
                        left: 30.w,
                        right: 30.w,
                      ),
                      child: textFormField(
                        hint: "maestro@symphony.com",
                        controller: controller.controllerEmail,
                        key1: controller.keyEmail,
                        fontSize: 14.sp,
                        height: 58.h,
                        width: 326.w,
                        color: MyColor.secondTextColor,
                      ),
                    ),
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
                    builder: (controller) => Container(
                      margin: EdgeInsets.only(
                        top: 8.h,
                        left: 30.w,
                        right: 30.w,
                      ),
                      child: SecureTextForm(
                        hint: "* * * * * * * * * * *",
                        controller: registerController.controllerPassword,
                        key1: registerController.keyPassword,
                        fontSize: 14.sp,
                        height: 58.h,
                        width: 326.w,
                        color: MyColor.colorForTextFormFieldInSell,
                      ),
                    ),
                  ),

                  GetBuilder<RegisterController>(
                    builder: (controller) => Container(
                      margin: EdgeInsets.only(left: 24.w),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Checkbox(
                            activeColor: MyColor.darkMode,
                            value: controller.RulesChecked,
                            onChanged: (value) {
                              controller.onRulesCheckedChanged(value);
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
                    ),
                  ),

                  Container(
                    margin: EdgeInsets.only(left: 30.w, right: 30.w, top: 16.h),
                    child: buttonHelper(
                      high: 60.h,
                      width: 326.w,
                      color: MyColor.darkMode,
                      text: "CREATE ACCOUNT",
                      textsize: 14.sp,
                      BorderColor: MyColor.darkMode,
                      textcolor: MyColor.ThirdTextColor,
                      onPressed: () async {
                        if (!registerController.RulesChecked ||
                            registerController
                                .controllerFullName
                                .text
                                .isEmpty ||
                            registerController.controllerEmail.text.isEmpty ||
                            registerController
                                .controllerPassword
                                .text
                                .isEmpty) {
                          Get.snackbar(
                            "Incomplete Information",
                            "Please fill in all required fields and agree to the terms to create an account.",
                            backgroundColor: Colors.redAccent,
                            colorText: Colors.white,
                          );
                          return;
                        } else {
                          await registerController.registerApi();
                        }
                      },
                    ),
                  ),
                  Container(
                    height: 50.h,
                    width: 326.w,
                    margin: EdgeInsets.only(left: 33.w, top: 20.h, right: 33.w),
                    decoration: BoxDecoration(
                      color: MyColor.CardColorForGoogle,
                      borderRadius: BorderRadius.all(Radius.circular(8).r),
                    ),
                    child: Stack(
                      children: [
                        Positioned(
                          top: 15.h,
                          left: 40.w,
                          child: Container(
                            //margin: EdgeInsets.only(left: 60.w),
                            height: 20.h,
                            width: 20.w,
                            child: Image.asset("images/Vector@3x.png"),
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Positioned(
                          top: 12.h,
                          left: 80.w,
                          child: Container(
                            margin: EdgeInsets.only(top: 2.h),
                            child: MyText(
                              yourtext: "Create Account with Apple",
                              fontFamily: "Manrope",
                              fontStyle: FontStyle.normal,
                              textColor: MyColor.colorForTextInSell,
                              fontSize: 14.sp,
                              fontWeight: FontWeight(1),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      controllerAPI.createWithGoogle();
                    },
                    child: Container(
                      height: 50.h,
                      width: 326.w,
                      margin: EdgeInsets.only(
                        left: 33.w,
                        top: 12.h,
                        right: 33.w,
                      ),
                      decoration: BoxDecoration(
                        color: MyColor.CardColorForGoogle,
                        borderRadius: BorderRadius.all(Radius.circular(8.r)),
                      ),
                      child: Stack(
                        children: [
                          Positioned(
                            top: 15.h,
                            left: 40.w,
                            child: Container(
                              //  margin: EdgeInsets.only(left: 60.w),
                              height: 20.h,
                              width: 20.w,
                              child: ClipRRect(
                                borderRadius: BorderRadiusGeometry.all(
                                  Radius.circular(60.r),
                                ),
                                child: Image.asset(
                                  "images/Gemini_Generated_Image_lslunelslunelslu.png",
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: 12.w),
                          Positioned(
                            top: 10.h,
                            left: 80.w,
                            child: Container(
                              margin: EdgeInsets.only(top: 2.h),
                              child: MyText(
                                yourtext: "Create Account with Google",
                                fontFamily: "Manrope",
                                fontStyle: FontStyle.normal,
                                textColor: MyColor.colorForTextInSell,
                                fontSize: 14.sp,
                                fontWeight: FontWeight(1),
                              ),
                            ),
                          ),
                        ],
                      ),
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
                          onPressed: () {
                            Get.offAll(
                              () => Log_In(),
                              transition: Transition
                                  .fadeIn, // نوع الحركة (مثلاً ظهور تدريجي)
                              duration: const Duration(milliseconds: 500),
                            );
                          },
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
      ),
    );
  }
}
