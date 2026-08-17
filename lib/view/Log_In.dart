import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:ouron/Components/ForgetPassword/DialogForgetPassword.dart';
import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Components/MyText.dart';
import 'package:ouron/Components/button_helper.dart';
import 'package:ouron/Components/secureTextForm.dart';
import 'package:ouron/Components/textFormField.dart';
import 'package:ouron/Controller/ControllerAPI.dart';
import 'package:ouron/Controller/SettingController/settingController.dart';
import 'package:ouron/main.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:get/get.dart';
import 'package:ouron/view/MainScreen.dart';
import 'package:ouron/view/Register.dart';
import 'package:ouron/view/Sell.dart';

class Log_In extends StatefulWidget {
  static bool loading = true;
  const Log_In({super.key});

  @override
  State<Log_In> createState() => _Log_InState();
}

GlobalKey<FormState> keyEmail = GlobalKey();
TextEditingController controllerEmail = TextEditingController();

GlobalKey<FormState> keyPassword = GlobalKey();
TextEditingController controllerPassword = TextEditingController();

class _Log_InState extends State<Log_In> {
  ControllerAPI apiforlogin = Get.put(ControllerAPI());

  @override
  Widget build(BuildContext context) {
    ControllerAPI controllerAPI = Get.find<ControllerAPI>();
    final screenHeight = MediaQuery.of(context).size.height;
    final screenW = MediaQuery.of(context).size.width;
    return GetBuilder<SettingsController1>(
      builder: (controller) => Scaffold(
        backgroundColor: MyColor.mainColor,
        body: SingleChildScrollView(
          child: SafeArea(
            child: Container(
              color: MyColor.colorForBackGroundSell,
              //  color: Color(0xffFAF5EE),
              height: 850.h,
              width: double.infinity.w,
              child: Stack(
                children: [
                  Positioned(
                    top: 0.h,
                    bottom: 0.h,
                    right: 0.w,
                    left: 0.w,
                    child: Container(
                      height: 100.h,
                      width: double.infinity.w,
                      decoration: BoxDecoration(
                        gradient: RadialGradient(
                          center: Alignment.topCenter,
                          radius: 1.8.r,
                          colors: [
                            Color(0xffD4AF37).withOpacity(0.2),
                            Color(0xff000000).withOpacity(0.2),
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
                        textColor: Color(0xffD4AF37),
                        fontSize: 36.sp,
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                  ),
                  Positioned(
                    top: 70.h,
                    left: 165.w,
                    child: SizedBox(
                      width: 48.w,
                      child: Divider(thickness: 1.h, color: Color(0xffD4AF37)),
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
                        color: MyColor.colorForBackGroundSell,
                        borderRadius: BorderRadius.all(Radius.circular(12.r)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            margin: EdgeInsets.only(
                              left: 37.h,
                              top: 37.h,
                              right: 37.h,
                            ),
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
                            margin: EdgeInsets.only(left: 33.w, right: 33.w),
                            child: textFormField(
                              keyBoardType: TextInputType.text,
                              hint: 'name@example.com',
                              controller: controllerEmail,
                              key1: keyEmail,
                              fontSize: 16.sp,
                              height: 58.h,
                              width: 276.w,
                              color: MyColor
                                  .colorForTextListAddNewInstrumentInSell,
                            ),
                          ),

                          Container(
                            margin: EdgeInsets.only(
                              left: 37.h,
                              top: 15.h,
                              right: 37.h,
                            ),
                            child: Row(
                              children: [
                                MyText(
                                  yourtext: "Password",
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
                            margin: EdgeInsets.only(
                              left: 33.w,
                              top: 10.h,
                              right: 33.w,
                            ),
                            child: SecureTextForm(
                              hint: 'Enter Password',
                              controller: controllerPassword,
                              key1: keyPassword,
                              fontSize: 16.sp,
                              height: 58.h,
                              width: 276.w,
                              color: MyColor.colorForTextFormFieldInSell,
                            ),
                          ),

                          InkWell(
                            onTap: () {
                              ForgetPasswordDialog.show();
                            },
                            child: Container(
                              margin: EdgeInsets.only(
                                left: 215.w,
                                top: 10.h,
                                right: 33.w,
                              ),
                              child: MyText(
                                yourtext: "Forgot Password?",
                                fontFamily: "Manrope",
                                fontStyle: FontStyle.normal,
                                textColor: Color(0xffD4AF37).withOpacity(0.7),
                                fontSize: 10.sp,
                                fontWeight: FontWeight(1),
                              ),
                            ),
                          ),

                          InkWell(
                            onTap: () {
                              bool check = true;
                              String message = "";
                              if (controllerEmail.text.isEmpty) {
                                check = false;
                                message = "please fill of Email field";
                              } else if (controllerPassword.text.isEmpty) {
                                check = false;
                                message = "please fill of Password field";
                              }
                              if (check) {
                                apiforlogin.apiForLogIn(
                                  email: controllerEmail,
                                  password: controllerPassword,
                                );
                              } else {
                                Get.snackbar(
                                  "Error",
                                  message,
                                  titleText: Text(
                                    "Error",
                                    style: TextStyle(color: Colors.white),
                                  ),
                                  messageText: Text(
                                    message,
                                    style: TextStyle(
                                      color: const Color.fromARGB(255, 0, 0, 0),
                                    ),
                                  ),
                                  backgroundColor: const Color.fromARGB(
                                    255,
                                    225,
                                    77,
                                    77,
                                  ),
                                );
                              }
                            },
                            child: Container(
                              margin: EdgeInsets.only(
                                left: 33.w,
                                top: 24.h,
                                right: 33.w,
                              ),
                              child: buttonHelper(
                                high: 52.h,
                                width: 276.w,
                                color: Color(0xffD4AF37),
                                text: 'LOG IN',
                                textsize: 14.sp,
                                BorderColor: Color(0xffD4AF37).withOpacity(0.2),
                                textcolor: Color(0xff000000),
                              ),
                            ),
                          ),

                          Container(
                            margin: EdgeInsets.only(
                              left: 33.w,
                              top: 39.h,
                              right: 33.w,
                            ),
                            child: Row(
                              children: [
                                SizedBox(
                                  width: 100.w,
                                  child: Divider(
                                    color: Color(0xff292524),
                                    thickness: 1.h,
                                  ),
                                ),
                                Container(
                                  padding: EdgeInsets.only(
                                    left: 18.w,
                                    right: 18.w,
                                  ),
                                  child: MyText(
                                    yourtext: "OR",
                                    fontFamily: "Manrope",
                                    fontStyle: FontStyle.normal,
                                    textColor: Color(0xff292524),
                                    fontSize: 10.sp,
                                    fontWeight: FontWeight(1),
                                  ),
                                ),
                                SizedBox(
                                  width: 120.w,
                                  child: Divider(
                                    color: Color(0xff292524),
                                    thickness: 1.h,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            height: 50.h,
                            width: 276.w,
                            margin: EdgeInsets.only(
                              left: 33.w,
                              top: 32.h,
                              right: 33.w,
                            ),
                            decoration: BoxDecoration(
                              color: MyColor.CardColorForGoogle,
                              borderRadius: BorderRadius.all(
                                Radius.circular(8).r,
                              ),
                            ),
                            child: Stack(
                              children: [
                                Positioned(
                                  top: 15.h,
                                  left: 60.w,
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
                                  left: 100.w,
                                  child: Container(
                                    margin: EdgeInsets.only(top: 2.h),
                                    child: MyText(
                                      yourtext: "Sign in with Apple",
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
                            onTap: () async {
                              await controllerAPI.loginWithGoogle();
                            },
                            child: Container(
                              height: 50.h,
                              width: 276.w,
                              margin: EdgeInsets.only(
                                left: 33.w,
                                top: 12.h,
                                right: 33.w,
                              ),
                              decoration: BoxDecoration(
                                color: MyColor.CardColorForGoogle,
                                borderRadius: BorderRadius.all(
                                  Radius.circular(8.r),
                                ),
                              ),
                              child: Stack(
                                children: [
                                  Positioned(
                                    top: 15.h,
                                    left: 60.w,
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
                                    left: 100.w,
                                    child: Container(
                                      margin: EdgeInsets.only(top: 2.h),
                                      child: MyText(
                                        yourtext: "Sign in with Google",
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
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 40.h,
                    left: 80.w,
                    child: Row(
                      children: [
                        MyText(
                          yourtext: "Don't have an account? ",
                          fontFamily: "Manrope",
                          fontStyle: FontStyle.normal,
                          textColor: Color(0xff78716C),
                          fontSize: 14.sp,
                          fontWeight: FontWeight(1),
                        ),
                        SizedBox(width: 10.w),
                        InkWell(
                          onTap: () => Get.offAll(
                            () => Register(),
                            transition: Transition
                                .fadeIn, // نوع الحركة (مثلاً ظهور تدريجي)
                            duration: const Duration(milliseconds: 500),
                          ),
                          child: MyText(
                            yourtext: "Sign Up ",
                            fontFamily: "Manrope",
                            fontStyle: FontStyle.normal,
                            textColor: Color(0xffD4AF37),
                            fontSize: 14.sp,
                            fontWeight: FontWeight(1),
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
