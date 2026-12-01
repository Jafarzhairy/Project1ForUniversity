import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Components/MyText.dart';
// 🌟 الدالة المسؤولة عن ظهور ديالوج التقييم
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:ouron/Controller/ControllerAPI.dart';
import 'package:ouron/Controller/SettingController/settingController.dart';

Future<void> showRatingDialog(BuildContext context,int id) async {
  ControllerAPI controllerAPI = Get.put(
    ControllerAPI(),
  ); // إنشاء نسخة من الكونترولر
  // عرفنا المتغير هون لحتى الدالة تشتغل بأي مكان حتى لو الكلاس StatelessWidget
  double rateValue = 0.0;

  return await showDialog(
    context: context,
    builder: (context) => AlertDialog(
      insetPadding: EdgeInsets.zero,
      backgroundColor: Colors.transparent,
      content: StatefulBuilder(
        builder: (context, setState) {
          return Container(
            decoration: const BoxDecoration(
              color: Color(0xffffffff),
              borderRadius: BorderRadius.all(Radius.circular(15)),
            ),
            height: 200,
            width: 250,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 15),
                Container(
                  alignment: Alignment.center,
                  width: 250,
                  height: 20,
                  child: const Text(
                    "Rate this Order", // فيك تعدل النص
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Color.fromARGB(255, 80, 64, 8),
                    ),
                  ),
                ),
                const SizedBox(height: 40),

                // طباعة الرقم فوق النجوم
                Container(
                  margin: const EdgeInsets.only(left: 30),
                  child: Text(
                    "Rating ${(rateValue).toStringAsFixed(0)}",
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.amber,
                    ),
                  ),
                ),

                // 🌟 شريط النجوم
                Center(
                  child: RatingBar.builder(
                    updateOnDrag: true,
                    // 🌟 السحر هون: ثبتنا لون النجوم الفاضية على الرمادي لحتى تضل ظاهرة دائماً
                    unratedColor: Colors.grey.shade300,
                    itemBuilder: (context, index) {
                      return const Icon(Icons.star, color: Colors.amber);
                    },
                    minRating: 1,
                    onRatingUpdate: (rating) {
                      setState(() {
                        rateValue = rating.toDouble();
                      });
                    },
                  ),
                ),
                const SizedBox(height: 20),

                // 🌟 زر تأكيد التقييم
                GestureDetector(
                  onTap: ()async {
                    print("التقييم الذي اختاره المستخدم: $rateValue");
                  await  controllerAPI.rating(id, rateValue);
                    Navigator.pop(context); // لإغلاق الديالوج
                  },
                  child: Container(
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(
                      color: Color.fromARGB(255, 247, 227, 227),
                      borderRadius: BorderRadius.all(Radius.circular(13)),
                    ),
                    margin: const EdgeInsets.only(left: 160),
                    height: 25,
                    width: 80,
                    child: const Text(
                      "Confirm Rate",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 10,
                        color: Colors.amber,
                        fontWeight: FontWeight.bold,
                      ),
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

class HelperforExpandedOrder extends StatelessWidget {
  final String image;
  final String name;
  final String endDate;
  final double price; // ممكن تغيرها لـ "استئجار" حسب نوع الطلب
  final int user_id; // مطلوب لإرساله إلى API عند التقييم

  const HelperforExpandedOrder({
    super.key,
    required this.image,
    required this.name,
    required this.price,
    required this.endDate,
    required this.user_id,
  });

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SettingsController1>(builder: (controller) => 
       Container(
        decoration: BoxDecoration(
          color: Color(0xff1C1A18),
          borderRadius: BorderRadius.all(Radius.circular(12.r)),
        ),
        width: 320.w,
        child: Row(
          //  crossAxisAlignment: CrossAxisAlignment.min,
          children: [
            Container(
              height: 80.h,
              width: 80.w,
              padding: EdgeInsets.all(8.r),
      
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(12.r)),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.all(Radius.circular(12.r)),
                child: Image.asset(image, fit: BoxFit.cover),
              ),
            ),
            Column(
              children: [
                MyText(
                  yourtext: name,
                  fontFamily: "Manrope",
                  textColor: Colors.white,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.bold,
                  fontStyle: FontStyle.italic,
                ),
                SizedBox(height: 10.h),
                // حط الـ Widgets تبعوتك هون...
                MyText(
                  yourtext: "\$ $price", // أو "استئجار" حسب نوع الطلب
                  fontFamily: "Manrope",
                  textColor: Colors.white,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.bold,
                  fontStyle: FontStyle.italic,
                ),
              ],
            ),
            SizedBox(width: 20.w),
            Column(
              children: [
                MyText(
                  yourtext: "End Date: $endDate", // أو "استئجار" حسب نوع الطلب
                  fontFamily: "Manrope",
                  textColor: Colors.white,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.bold,
                  fontStyle: FontStyle.italic,
                ),
                SizedBox(height: 10.h),
                // حط الـ Widgets تبعوتك هون...
                GestureDetector(
                  onTap: () async {
                    await showRatingDialog(
                      context,
                      user_id
                    ); // استدعاء الدالة لفتح ديالوج التقييم
                  },
                  child: Row(
                    children: [
                      MyText(
                        yourtext: "Rate Saller", // أو "استئجار" حسب نوع الطلب
                        fontFamily: "Manrope",
                        textColor: MyColor.darkMode,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.bold,
                        fontStyle: FontStyle.italic,
                      ),
                      SizedBox(width: 5.w),
                      Icon(Icons.star, color: MyColor.darkMode, size: 20.sp),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
