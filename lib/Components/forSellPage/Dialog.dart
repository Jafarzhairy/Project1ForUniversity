import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ouron/Components/MyText.dart';
import 'package:ouron/Components/RadioList.dart';
import 'package:ouron/Components/button_helper.dart';
import 'package:ouron/Controller/SettingController/settingController.dart';

// تأكد من عمل import لـ MyText و Radiolist و buttonHelper تبعك هون

class ConfirmUploadDialog {
  // عملناها دالة Static لحتى نستدعيها باسم الكلاس مباشرة
  // حطينا بقلبها دالة onConfirm لحتى ترجعلنا الخيارات اللي اختارها المستخدم
  static void show({
    required Function(int announcement, int repricing) onConfirm,
  }) {
    // هدول المتغيرات صاروا خاصين بالديالوج لحاله وما عاد يخربطوا الصفحة الأساسية
    int stateOrder = 0;
    int statePricer = 0;
    int announcement = -1;
    int repricing = -1;

    Get.defaultDialog(
      backgroundColor: const Color.fromARGB(255, 52, 45, 45),
      title: "Choose Carefully",
      titleStyle: const TextStyle(
        color: Colors.white,
        fontSize: 24,
        fontWeight: FontWeight.bold,
      ),
      content: GetBuilder<SettingsController1>(
        builder: (controller) => StatefulBuilder(
          builder: (BuildContext context, StateSetter dialogSetState) {
            return Container(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ------------------ السؤال الأول ------------------
                  ListTile(
                    title: MyText(
                      yourtext: 'publish_cost_msg'.tr,
                      fontFamily: "Manrope",
                      fontStyle: FontStyle.normal,
                      textColor: const Color.fromARGB(115, 210, 196, 196),
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Row(
                    children: [
                      Container(
                        margin: EdgeInsets.only(left: 10.w, right: 10.w),
                        child: Radiolist(
                          number: 1,
                          groupValue: stateOrder,
                          onChanged: (value) {
                            dialogSetState(() {
                              stateOrder = value!;
                              announcement = 1;
                            });
                          },
                        ),
                      ),
                      MyText(
                        yourtext: "Yes".tr,
                        fontFamily: "Manrope",
                        fontStyle: FontStyle.normal,
                        textColor: const Color.fromARGB(255, 255, 255, 253),
                        fontSize: 16.sp,
                        fontWeight: FontWeight(1),
                      ),
                      Container(
                        margin: EdgeInsets.only(left: 30.w, right: 30.w),
                        child: Radiolist(
                          number: 2,
                          groupValue: stateOrder,
                          onChanged: (value) {
                            dialogSetState(() {
                              stateOrder = value!;
                              announcement = 0;
                            });
                          },
                        ),
                      ),
                      MyText(
                        yourtext: "No".tr,
                        fontFamily: "Manrope",
                        fontStyle: FontStyle.normal,
                        textColor: const Color.fromARGB(255, 255, 255, 253),
                        fontSize: 16.sp,
                        fontWeight: FontWeight(1),
                      ),
                    ],
                  ),
                  SizedBox(height: 20.h),

                  // ------------------ السؤال الثاني ------------------
                  ListTile(
                    title: MyText(
                      yourtext:
                          "Do You Want To Let Users Discuss With you about Price For This Instrument"
                              .tr,
                      fontFamily: "Manrope",
                      fontStyle: FontStyle.normal,
                      textColor: const Color.fromARGB(115, 210, 196, 196),
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Row(
                    children: [
                      Container(
                        margin: EdgeInsets.only(left: 10.w, right: 10.w),
                        child: Radiolist(
                          number: 1,
                          groupValue: statePricer,
                          onChanged: (value) {
                            dialogSetState(() {
                              statePricer = value!;
                              repricing = 1;
                            });
                          },
                        ),
                      ),
                      MyText(
                        yourtext: "Yes".tr,
                        fontFamily: "Manrope",
                        fontStyle: FontStyle.normal,
                        textColor: const Color.fromARGB(255, 255, 255, 253),
                        fontSize: 16.sp,
                        fontWeight: FontWeight(1),
                      ),
                      Container(
                        margin: EdgeInsets.only(left: 30.w, right: 30.w),
                        child: Radiolist(
                          number: 2,
                          groupValue: statePricer,
                          onChanged: (value) {
                            dialogSetState(() {
                              statePricer = value!;
                              repricing = 0;
                            });
                          },
                        ),
                      ),
                      MyText(
                        yourtext: "No".tr,
                        fontFamily: "Manrope",
                        fontStyle: FontStyle.normal,
                        textColor: const Color.fromARGB(255, 255, 255, 253),
                        fontSize: 16.sp,
                        fontWeight: FontWeight(1),
                      ),
                    ],
                  ),
                  SizedBox(height: 20.h),

                  // ------------------ زر التأكيد ------------------
                  InkWell(
                    onTap: () {
                      // 🌟 السحر هون: لما يكبس رح نمرر القيمتين للصفحة الرئيسية لتكمل شغلها!
                      onConfirm(announcement, repricing);
                    },
                    child: Center(
                      child: buttonHelper(
                        // تأكد إنك عامل import للـ buttonHelper
                        high: 50.h,
                        width: 280.w,
                        color: const Color(0xffD4AF37),
                        text: "Confirm".tr,
                        textsize: 16.sp,
                        BorderColor: const Color(0xffD4AF37),
                        textcolor: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
