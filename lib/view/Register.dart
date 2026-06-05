import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
// import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/state_manager.dart';
import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Components/MyText.dart';
import 'package:ouron/Components/button_helper.dart';
import 'package:ouron/Components/secureTextForm.dart';
import 'package:ouron/Components/textFormField.dart';
import 'package:ouron/Controller/ControllerimagePicker.dart';
import 'package:ouron/Controller/Register_Controller.dart';
import 'package:ouron/view/Rental.dart';
import 'package:ouron/view/Sell.dart';


RegisterController registerController = Get.put(RegisterController());
ControllerimagePicker controllerimagePicker = Get.put(ControllerimagePicker());

class Register extends StatelessWidget {
  const Register({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: MyColor.mainColor,
      body: SafeArea(
        child: Container(
          width: double.infinity,
          height: 960.h,
          color: MyColor.mainColor,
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
                        color: MyColor.secondTextColor,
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
                        color: MyColor.secondTextColor,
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

                GetBuilder<ControllerimagePicker>(
                  init: ControllerimagePicker(),
                  builder: (controller) => Container(
                    margin: EdgeInsets.only(top: 10.h, left: 24.w, right: 24.w),
                    child: TextButton(
                      onPressed: () {
                        if (controller.selectedImages.length >= 2) {
                          Get.snackbar(
                            "Limit Reached",
                            "You can only select up to 2 images.",
                            backgroundColor: Colors.redAccent,
                            colorText: Colors.white,
                          );
                          return;
                        }
                        controller.showImagePickerOptions();
                      },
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
                ),

                Container(
                  margin: EdgeInsets.only(top: 8.h, left: 24.w, right: 24.w),
                  child: Obx(() {
                    if (imageController.selectedImages.isEmpty) {
                      return SizedBox.shrink();
                    }

                    return Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: List.generate(
                        imageController.selectedImages.length,
                        (index) {
                          return Stack(
                            children: [
                              // الصورة
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.file(
                                  imageController.selectedImages[index],
                                  height: 80,
                                  width: 80,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              // زر الحذف الصغير فوق الصورة (عشان يقدر يغير رأيه)
                              Positioned(
                                top: -5,
                                right: -5,
                                child: IconButton(
                                  icon: Icon(Icons.cancel, color: Colors.red),
                                  onPressed: () {
                                    imageController.removeImage(index);
                                  },
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    );
                  }),
                ),

                GetBuilder<RegisterController>(
                  init: RegisterController(),
                  builder: (RegisterController) {
                    return Container(
                      margin: EdgeInsets.only(left: 24.w),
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
                  margin: EdgeInsets.only(left: 30.w, right: 30.w, top: 16.h),
                  child: buttonHelper(
                    high: 60.h,
                    width: 326.w,
                    color: MyColor.darkMode,
                    text: "CREATE ACCOUNT",
                    textsize: 14.sp,
                    BorderColor: MyColor.darkMode,
                    textcolor: MyColor.ThirdTextColor,
                    onPressed: () {
                      if (!registerController.RulesChecked ||
                          controllerimagePicker.selectedImages.isEmpty ||
                          registerController.controllerFullName.text.isEmpty ||
                          registerController.controllerEmail.text.isEmpty ||
                          registerController.controllerPassword.text.isEmpty ||
                          controllerimagePicker.selectedImages.length < 2) {
                        Get.snackbar(
                          "Incomplete Information",
                          "Please fill in all required fields and agree to the terms to create an account.",
                          backgroundColor: Colors.redAccent,
                          colorText: Colors.white,
                        );
                        return;
                      } else {
                        registerController.RegisterApi(
                          image1:
                              controllerimagePicker.selectedImages.isNotEmpty
                              ? controllerimagePicker.selectedImages[0]
                              : null,
                          image2: controllerimagePicker.selectedImages[1],
                        );
                      }
                    },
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
                          Get.offNamed("/Login");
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
    );
  }
}
