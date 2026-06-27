import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Components/forSellPage/Add_Audio.dart';
import 'package:ouron/Components/forSellPage/Add_Images.dart';
import 'package:ouron/Components/forSellPage/Show_Dialog.dart';
import 'package:ouron/Components/forSellPage/State_instrument.dart';
import 'package:ouron/Components/forSellPage/TypeAndDescription.dart';
import 'package:ouron/Components/forSellPage/forListViewInfo.dart';
import 'package:ouron/Components/forSellPage/forSellButtonNewInstrument.dart';
import 'package:ouron/Components/forSellPage/infoForSell.dart';
import 'package:ouron/Controller/ControllerimagePicker.dart';

// 🌟 تأكد من استدعاء الكونترولر الجديد تبعك هون
import 'package:ouron/Controller/SellController.dart';
import 'package:ouron/Controller/VideoController.dart';

// 🌟 حولناها لـ StatelessWidget لأداء أسرع بأضعاف
class Sell extends StatelessWidget {
  const Sell({super.key});

  @override
  Widget build(BuildContext context) {
    // 🌟 استدعاء الكنترولر (هاد اللي رح يعوضنا عن كل المتغيرات اللي مسحناها)
    final SellController sellCtrl = Get.put(SellController());
    Get.put(ControllerimagePicker());
    Get.put(VideoController());
    return Center(
      child: Container(
        color: MyColor.colorForBackGroundSellInDark,
        child: Container(
          margin: EdgeInsets.only(top: 32.h, left: 24.w, right: 24.w),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 1. هيدر الصفحة
                const Infoforsell(),
                SizedBox(height: 20.h),

                // 2. زر إضافة آلة جديدة
                const Forsellbuttonnewinstrument(),
                SizedBox(height: 30.h),

                // 3. الإحصائيات
                const Forlistviewinfo(),
                SizedBox(height: 20.h),

                // 4. فورم الرفع الأساسي
                Container(
                  key: sellCtrl
                      .scrollKey, // 👈 أخدنا مفتاح السكرول من الكونترولر
                  width: 342.w,
                  // شلنا الـ height: 1800 لحتى الفورم ياخد الطول اللي بيحتاجه بس (أفضل للـ UI)
                  decoration: BoxDecoration(
                    color: MyColor.colorForCardInSellInDark,
                    borderRadius: BorderRadius.all(Radius.circular(12.r)),
                  ),
                  child: Padding(
                    // استخدمنا Padding بدل الـ margin تبع الـ Center عشان الترتيب يكون أصح
                    padding: EdgeInsets.only(
                      top: 32.h,
                      left: 32.w,
                      right: 32.w,
                      bottom: 32.h, // ضفنا مسافة من تحت عشان ما يلزق الزر
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Type_And_Description(),
                        SizedBox(height: 24.h),

                        const StateInstrument(),
                        SizedBox(height: 20.h),

                        const AddImages(),
                        const AddAudio(),
                        SizedBox(height: 30.h),

                        // زر التأكيد وإظهار الديالوج
                        const ShowDialog(),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 30.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
