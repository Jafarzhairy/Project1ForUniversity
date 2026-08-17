import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ouron/Components/ForgetPassword/DialogForgetPassword.dart';
import 'package:ouron/Components/ForgetPassword/NewPassswordDialog.dart';
import 'package:ouron/Components/button_helper.dart';
import 'package:ouron/Controller/ControllerAPI.dart';
import 'package:pinput/pinput.dart';

class OtpDialog {
  
   
  // ==========================================
  // دالة عرض واجهة المربعات (UI) فقط
  // ==========================================
  static void show() {
     ControllerAPI controllerAPI = Get.find<ControllerAPI>();
     String pinCode = "";
    // تعريف الثيم الخاص بالمربعات
    final defaultPinTheme = PinTheme(
      width: 56.w,
      height: 56.h,
      textStyle: TextStyle(
        fontSize: 22.sp,
        color: Colors.white,
        fontWeight: FontWeight.w600,
      ),
      decoration: BoxDecoration(
        color: const Color(0xff57534E),
        borderRadius: BorderRadius.circular(10.r),
      ),
    );

    // عرض الديالوج
    Get.defaultDialog(
      backgroundColor: const Color.fromARGB(255, 52, 45, 45),
      title: "Enter Verification Code".tr,
      titlePadding: EdgeInsets.only(top: 20.h, bottom: 10.h),
      titleStyle: const TextStyle(
        color: Colors.white,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
      content: Container(
        margin: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
        // 🌟 حولنا الـ Content لـ Column ليحوي المربعات والزر تحت بعض
        child: Column(
          mainAxisSize:
              MainAxisSize.min, // ضروري عشان الديالوج ما ياخد كل الشاشة
          children: [
            Directionality(
              textDirection: TextDirection.ltr,
              child: Pinput(
                length: 4,
                defaultPinTheme: defaultPinTheme,
                focusedPinTheme: defaultPinTheme.copyDecorationWith(
                  border: Border.all(color: const Color(0xffD4AF37), width: 2),
                ),
                // رجعنا المؤشر لشكله الطبيعي الصغير
                cursor: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      margin: EdgeInsets.only(bottom: 9.h),
                      width: 22.w,
                      height: 2.h,
                      color: const Color(0xffD4AF37),
                    ),
                  ],
                ),
                onCompleted: (pin) async {
                  print("الكود المكتوب هو: $pin");
                  pinCode = pin;
                  // استدعاء دالة التحقق من السيرفر (لا تنسى الـ await)
                  // bool isSuccess = await yourController.verifyOtp(pin);
              
                  // بفرض إنو isSuccess رجعت true (الكود صحيح)
                  bool isSuccess = true; // هاد للتيست، امسحه واربطه بدالتك
              
                  if (isSuccess) {
                    Get.back();
                    await controllerAPI.verifyOtpCode(
                      pinCode,
                     controllerAPI.emailPassword,
                    ); // 🌟 سكرنا ديالوج الـ OTP
                    NewPasswordDialog.show(); // 🌟 فتحنا ديالوج كلمة المرور الجديدة
                  }
                },
              ),
            ),

            SizedBox(height: 30.h), // 🌟 مسافة بين المربعات والزر
            // 🌟 الزر صار برا الـ Pinput ومكانه صحيح هلا
            InkWell(
              onTap: () async {
                Get.back();
                await controllerAPI.verifyOtpCode(
                  pinCode,
                  controllerAPI.emailPassword,
                );
              },
              child: buttonHelper(
                high: 50.h,
                width: 276.w,
                color: const Color(0xffD4AF37),
                text: 'continue to new password',
                textsize: 16.sp,
                BorderColor: const Color(0xffD4AF37),
                textcolor: Colors.white,
                // لا تنسى تضيف دالة الضغط للزر إذا كان الـ buttonHelper تبعك بيدعمها
                /* onPressed: () {
                  Get.back(); // نسكر ديالوج الـ OTP
                  NewPasswordDialog.show(); // نفتح ديالوج الباسورد الجديد
                }, */
              ),
            ),
          ],
        ),
      ),
    );
  }
}
