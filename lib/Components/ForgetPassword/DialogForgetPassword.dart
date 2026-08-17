import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ouron/Components/ForgetPassword/ForOTP.dart';
import 'package:ouron/Components/MyText.dart';
import 'package:ouron/Components/RadioList.dart';
import 'package:ouron/Components/button_helper.dart';
import 'package:ouron/Components/textFormField.dart';
import 'package:ouron/Controller/ControllerAPI.dart';

// تأكد من عمل import لـ MyText و Radiolist و buttonHelper تبعك هون

class ForgetPasswordDialog {
  static GlobalKey<FormState> keyEmail = GlobalKey();
  
  static ControllerAPI controllerAPI = Get.find<ControllerAPI>();

  // عملناها دالة Static لحتى نستدعيها باسم الكلاس مباشرة
  // حطينا بقلبها دالة onConfirm لحتى ترجعلنا الخيارات اللي اختارها المستخدم
  static void show() {
     TextEditingController controllerEmail = TextEditingController();
    // هدول المتغيرات صاروا خاصين بالديالوج لحاله وما عاد يخربطوا الصفحة الأساسية

    Get.defaultDialog(
      backgroundColor: const Color.fromARGB(255, 52, 45, 45),
      title: "36".tr,
      titleStyle: const TextStyle(
        color: Colors.white,
        fontSize: 24,
        fontWeight: FontWeight.bold,
      ),

      content: StatefulBuilder(
        builder: (BuildContext context, StateSetter dialogSetState) {
          return Container(
            margin: EdgeInsets.only(left: 10.h, right: 10.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  // margin: EdgeInsets.only(left: 10.h, right: 37.h),
                  child: MyText(
                    yourtext: "37".tr,
                    fontFamily: "Manrope",
                    fontStyle: FontStyle.normal,
                    textColor: const Color.fromARGB(255, 185, 177, 177),
                    fontSize: 12.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 10.h),
                SizedBox(
                  // margin: EdgeInsets.only(left: 33.w, right: 33.w),
                  child: textFormField(
                    keyBoardType: TextInputType.text,
                    hint: 'name@example.com',
                    controller: controllerEmail,
                    key1: keyEmail,
                    fontSize: 16.sp,
                    height: 58.h,
                    width: 276.w,
                    color: Color(0xff57534E),
                  ),
                ),
                SizedBox(height: 20.h),
                InkWell(
                  onTap: () {
                    Get.back();
                    controllerAPI.sendEmail(controllerEmail.text);
                 
                  },
                  child: buttonHelper(
                    high: 50.h,
                    width: 276.w,
                    color: Color(0xffD4AF37),
                    text: '38'.tr,
                    textsize: 16.sp,
                    BorderColor: Color(0xffD4AF37),
                    textcolor: Colors.white,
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
