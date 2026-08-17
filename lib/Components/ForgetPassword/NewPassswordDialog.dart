import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ouron/Components/MyText.dart';
import 'package:ouron/Components/textFormField.dart';
import 'package:ouron/Components/button_helper.dart';
import 'package:ouron/Controller/ControllerAPI.dart';
import 'package:ouron/view/Log_In.dart'
    as ForgetPasswordDialog; // تأكد من المسار

class NewPasswordDialog {
  static ControllerAPI controllerAPI = Get.find<ControllerAPI>();

  static void show() {
    GlobalKey<FormState> keyNewPass = GlobalKey();
    TextEditingController controllerNewPass = TextEditingController();
    Get.defaultDialog(
      backgroundColor: const Color.fromARGB(255, 52, 45, 45),
      title: "41".tr,
      titlePadding: EdgeInsets.only(top: 20.h, bottom: 0),
      contentPadding: EdgeInsets.only(top: 10.h, bottom: 20.h),
      titleStyle: const TextStyle(
        color: Colors.white,
        fontSize: 24,
        fontWeight: FontWeight.bold,
      ),
      content: StatefulBuilder(
        builder: (BuildContext context, StateSetter dialogSetState) {
          return Container(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 1. عنوان حقل كلمة المرور الجديدة
                Container(
                  margin: EdgeInsets.only(left: 37.h, top: 5.h, right: 37.h),
                  child: MyText(
                    yourtext: "41".tr,
                    fontFamily: "Manrope",
                    fontStyle: FontStyle.normal,
                    textColor: Colors.white,
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                SizedBox(height: 10.h),
                // حقل كلمة المرور الجديدة
                Container(
                  margin: EdgeInsets.only(left: 33.w, right: 33.w),
                  child: textFormField(
                    keyBoardType: TextInputType.visiblePassword,
                    hint: '********',
                    key1: keyNewPass,
                    controller: controllerNewPass,

                    fontSize: 16.sp,
                    height: 58.h,
                    width: 276.w,
                    color: const Color(0xff57534E),
                    // إذا عندك خاصية الإخفاء (isPassword) بالويدجت تبعك ضيفها هون
                  ),
                ),

                SizedBox(height: 25.h),

                // 3. زر الحفظ
                Center(
                  child: buttonHelper(
                    width: 200.w,
                    high: 50.h,
                    color: const Color(0xffD4AF37), // اللون الذهبي
                    text: "42".tr,
                    textcolor: Colors.black,
                    onPressed: () async {
                      Get.back();
                      await controllerAPI.newPassword(
                        controllerNewPass.text,
                        controllerAPI.emailPassword,
                      );

                      // هون بتستدعي دالة السيرفر لتبعت الباسورد الجديدة
                      // print("New Password: ${controllerNewPass.text}");

                      // إذا تم الحفظ بنجاح، بتسكر الديالوج وبتنقله لشاشة تسجيل الدخول
                    },
                    textsize: 12.sp,
                    BorderColor: const Color(0xffD4AF37),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
