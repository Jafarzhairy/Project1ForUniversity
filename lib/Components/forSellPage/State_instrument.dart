import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Components/MyText.dart';
import 'package:ouron/Components/RadioList.dart';
import 'package:ouron/Components/textFormField.dart';

// 🌟 تأكد من مسار الكنترولر تبعك
import 'package:ouron/Controller/SellController.dart';

// 🌟 حولناها لـ StatelessWidget
class StateInstrument extends StatelessWidget {
  const StateInstrument({super.key});

  @override
  Widget build(BuildContext context) {
    // 🌟 استدعاء الكنترولر الأساسي
    // final SellController sellCtrl = Get.find<SellController>();

    // 🌟 غلفنا الكود بـ GetBuilder لحتى يتحدث شكل أزرار الراديو والحقول بدون setState
    return GetBuilder<SellController>(
      builder: (controller) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ==========================================
            // 1. قسم نوع العرض (بيع / إيجار)
            // ==========================================
            Row(
              children: [
                MyText(
                  yourtext: "I will put it for:".tr, // 💡 تصحيح إملائي
                  fontFamily: "Manrope",
                  fontStyle: FontStyle.normal,
                  textColor: MyColor.colorForTextListAddNewInstrumentInSell,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w800,
                ),
                // SizedBox(width: 2.w),
                Radiolist(
                  number: 1,
                  groupValue: controller.myState, // 👈 نقرأ من الكنترولر
                  onChanged: (int? value) {
                    controller.updateRentOrSell(value!); // 👈 نحدث من الكنترولر
                  },
                ),
                // SizedBox(width: 5.w),
                MyText(
                  yourtext: "Renting".tr, // 💡 تصحيح إملائي
                  fontFamily: "Manrope",
                  fontStyle: FontStyle.normal,
                  textColor: MyColor.colorForTextListAddNewInstrumentInSell,
                  fontSize: 14.sp,
                  fontWeight: FontWeight(1),
                ),
                SizedBox(width: 10.w),
                Radiolist(
                  number: 2,
                  groupValue: controller.myState, // 👈 نقرأ من الكنترولر
                  onChanged: (int? value) {
                    controller.updateRentOrSell(value!); // 👈 نحدث من الكنترولر
                  },
                ),
                SizedBox(width: 5.w),
                MyText(
                  yourtext: "Selling".tr,
                  fontFamily: "Manrope",
                  fontStyle: FontStyle.normal,
                  textColor: MyColor.colorForTextListAddNewInstrumentInSell,
                  fontSize: 14.sp,
                  fontWeight: FontWeight(1),
                ),
              ],
            ),
            SizedBox(height: 10.h),

            // ==========================================
            // 2. قسم حالة الآلة (جديد / مستعمل)
            // ==========================================
            Row(
              children: [
                MyText(
                  yourtext: "Instrument State :".tr, // 💡 ترتيب الكلمات
                  fontFamily: "Manrope",
                  fontStyle: FontStyle.normal,
                  textColor: MyColor.colorForTextListAddNewInstrumentInSell,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w800,
                ),
                SizedBox(width: 5.w),
                Radiolist(
                  number: 1,
                  groupValue:
                      controller.stateInstrument, // 👈 نقرأ من الكنترولر
                  onChanged: (int? value) {
                    controller.updateInstrumentCondition(
                      value!,
                    ); // 👈 نحدث من الكنترولر
                  },
                ),
                // SizedBox(width: 5.w),
                MyText(
                  yourtext: "New".tr,
                  fontFamily: "Manrope",
                  fontStyle: FontStyle.normal,
                  textColor: MyColor.colorForTextListAddNewInstrumentInSell,
                  fontSize: 14.sp,
                  fontWeight: FontWeight(1),
                ),
                SizedBox(width: 20.w),
                Radiolist(
                  number: 2,
                  groupValue:
                      controller.stateInstrument, // 👈 نقرأ من الكنترولر
                  onChanged: (int? value) {
                    controller.updateInstrumentCondition(
                      value!,
                    ); // 👈 نحدث من الكنترولر
                  },
                ),
                // SizedBox(width: 5.w),
                MyText(
                  yourtext: "Used".tr,
                  fontFamily: "Manrope",
                  fontStyle: FontStyle.normal,
                  textColor: MyColor.colorForTextListAddNewInstrumentInSell,
                  fontSize: 14.sp,
                  fontWeight: FontWeight(1),
                ),
              ],
            ),

            // ==========================================
            // 3. قسم السعر (يتغير بناءً على بيع أو إيجار)
            // ==========================================
            (controller.myState == 1) // 👈 نعتمد على الكنترولر لتغيير الواجهة
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 20.h),
                      MyText(
                        yourtext: "Rent / Day (\$)".tr,
                        fontFamily: "Manrope",
                        fontStyle: FontStyle.normal,
                        textColor:
                            MyColor.colorForTextListAddNewInstrumentInSell,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w800,
                      ),
                      SizedBox(height: 8.h),
                      textFormField(
                        keyBoardType: TextInputType
                            .number, // 💡 ضفتلك كيبورد أرقام هون كمان لسهولة الاستخدام
                        hint: "Rent price".tr,
                        controller:
                            controller.rentController, // 👈 من الكنترولر
                        key1: controller.keyForRent, // 👈 من الكنترولر
                        fontSize: 16.sp,
                        height: 60.h,
                        width: 130.w,
                        color: Colors.white.withOpacity(0.5),
                      ),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 20.h),
                      MyText(
                        yourtext: "Selling Price (\$)".tr,
                        fontFamily: "Manrope",
                        fontStyle: FontStyle.normal,
                        textColor:
                            MyColor.colorForTextListAddNewInstrumentInSell,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w800,
                      ),
                      SizedBox(height: 8.h),
                      textFormField(
                        keyBoardType: TextInputType.number,
                        hint: "Sell price".tr,
                        controller:
                            controller.sellController, // 👈 من الكنترولر
                        key1: controller.keyForSell, // 👈 من الكنترولر
                        fontSize: 16.sp,
                        height: 60.h,
                        width: 130.w,
                        color: MyColor.colorForTextListAddNewInstrumentInSell,
                      ),
                    ],
                  ),

            SizedBox(height: 20.h),

            // ==========================================
            // 4. قسم عدد الآلات
            // ==========================================
            MyText(
              yourtext: "How many instruments do you have of this type?"
                  .tr, // 💡 تصحيح إملائي
              fontFamily: "Manrope",
              fontStyle: FontStyle.normal,
              textColor: MyColor.colorForTextListAddNewInstrumentInSell,
              fontSize: 15.sp,
              fontWeight: FontWeight.w800,
            ),
            SizedBox(height: 10.h),
            textFormField(
              hint: 'Input Number'.tr,
              controller: controller.numController, // 👈 من الكنترولر
              key1: controller.numberOfInstrumentKey, // 👈 من الكنترولر
              fontSize: 16.sp,
              height: 60.h,
              width: 280.w,
              color: MyColor.colorForTextListAddNewInstrumentInSell,
              keyBoardType: TextInputType.number,
            ),
          ],
        );
      },
    );
  }
}
