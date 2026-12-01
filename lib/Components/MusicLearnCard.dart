import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Components/MyText.dart';
import 'package:ouron/Components/PlayMusicWidget.dart';
import 'package:ouron/Components/VideoViewForLearn.dart';
import 'package:ouron/Controller/LearnController.dart';
import 'package:ouron/Controller/SettingController/settingController.dart';
import 'package:ouron/view/DisplayPDF.dart';
import 'package:ouron/view/DisplayVideoWidget.dart';

class Musiclearncard extends StatelessWidget {
  final int index;
  const Musiclearncard({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    // GetBuilder الخارجي يكفي للوصول لكل بيانات الـ Controller بالداخل
    return GetBuilder<Learncontroller>(
      builder: (controller) {
        // تجهيز بيانات العنصر الحالي لتسهيل قراءتها واختصار الكود
        final lesson = controller.listOfLessons["data"][index];
        // 👇 استبدل السطور القديمة بهذا الكود الذكي والآمن
        final rawImage = lesson["image"];
        List images = [];
        if (rawImage is List) {
          images = rawImage;
        } else if (rawImage is String && rawImage.isNotEmpty) {
          images = [rawImage]; // لو اجت نص، بنحطها بقلب لستة بأمان
        }
        final String firstImageUrl = images.isNotEmpty ? images[0] : '';

        return GetBuilder<SettingsController1>(
          builder: (controller1) => Container(
            padding: EdgeInsets.only(left: 36.w, right: 36.w),
            height: 850.h,
            width: 358.w,
            decoration: BoxDecoration(
              color: MyColor.CardColorForLearnMusic,
              borderRadius: BorderRadiusDirectional.all(Radius.circular(16.r)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 32.h),
                Container(
                  height: 336.h,
                  width: 292.w,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: MyColor.darkMode.withAlpha(80),
                      width: 2.w,
                    ),
                    borderRadius: BorderRadius.all(Radius.circular(16.r)),
                  ),
                  child: Column(
                    children: [
                      SizedBox(height: 26.h),
                      // تعديل حاوي الصورة لعرضها من الإنترنت بشكل آمن
                      Container(
                        height: 128.h,
                        width: 128.w,
                        clipBehavior: Clip.antiAlias,
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.all(Radius.circular(8.r)),
                        ),
                        child: firstImageUrl.isNotEmpty
                            ? Image.network(
                                firstImageUrl,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return const Icon(
                                    Icons.broken_image,
                                    color: Colors.grey,
                                  );
                                },
                                loadingBuilder:
                                    (context, child, loadingProgress) {
                                      if (loadingProgress == null) return child;
                                      return const Center(
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                        ),
                                      );
                                    },
                              )
                            : const Icon(
                                Icons.image_not_supported,
                                color: Colors.grey,
                              ),
                      ),
                      SizedBox(height: 20.h),
                      Container(
                        width: 161.w,
                        height: 23.h,
                        decoration: BoxDecoration(
                          color: MyColor.darkMode.withAlpha(80),
                          borderRadius: BorderRadius.all(
                            Radius.circular(9999.r),
                          ),
                        ),
                        child: Center(
                          child: MyText(
                            yourtext: "MASTERCLASS PREVIEW",
                            fontFamily: "Manrope",
                            fontStyle: FontStyle.normal,
                            textColor: MyColor.darkMode,
                            fontSize: 10.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      SizedBox(height: 12.h),
                      MyText(
                        yourtext: lesson["song"] ?? '',
                        fontFamily: "EBGaramond",
                        fontStyle: FontStyle.normal,
                        textColor: MyColor.ThirdTextColor,
                        fontSize: 30.sp,
                        fontWeight: FontWeight.normal,
                      ),
                      SizedBox(height: 4.h),
                      // تعديل دمج النصوص لتفادي الـ Null Crash
                      MyText(
                        yourtext:
                            "${lesson["singer"] ?? ''} - ${lesson["instrument"] ?? ''}",
                        fontFamily: "Manrope",
                        fontStyle: FontStyle.normal,
                        textColor: MyColor.secondTextColor,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.normal,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 32.h),
                MyText(
                  yourtext: "VIDEO TO LEARN",
                  fontFamily: "Manrope",
                  fontStyle: FontStyle.normal,
                  textColor: MyColor.darkMode,
                  fontSize: 16,
                  fontWeight: FontWeight.normal,
                ),
                SizedBox(height: 12.h),

                // تم الاستغناء عن الـ GetBuilder الداخلي المتكرر هنا واستبداله بـ if/else مباشرة
                Align(
                  alignment: Alignment.center,
                  child: DisplayVideoWidget(
                    videoUrl:
                        controller.listOfLessons["data"][index]["video"] ?? '',
                  ),
                ),
                // Center(
                //     child: MyText(
                //       yourtext: "Video not Available",
                //       fontFamily: "Manrope",
                //       fontStyle: FontStyle.normal,
                //       textColor: MyColor.secondTextColor,
                //       fontSize: 16,
                //       fontWeight: FontWeight.normal,
                //     ),
                //   ),
                SizedBox(height: 12.h),
                MyText(
                  yourtext: "Musical note to learn",
                  fontFamily: "Manrope",
                  fontStyle: FontStyle.normal,
                  textColor: MyColor.darkMode,
                  fontSize: 16,
                  fontWeight: FontWeight.normal,
                ),

                SizedBox(height: 12.h),

                // ... الكود السابق ...
                SizedBox(height: 12.h),

                // 🌟 التعديل السحري هنا: إضافة InkWell للزر
                InkWell(
                  onTap: () {
                    // استخراج رابط الـ PDF من الداتا الجاية من الباك إند
                    // (تأكد من اسم المفتاح "pdf" حسب شو مسميه الباك إند عندك)
                    final String pdfUrl = lesson["pdf"] ?? '';

                    if (pdfUrl.isNotEmpty) {
                      // ننتقل لشاشة العرض ونمرر الرابط واسم فريد للملف
                      Get.to(
                        () => PdfViewerScreen(
                          pdfUrl: pdfUrl,
                          fileName:
                              "lesson_pdf_${lesson['id'] ?? index}", // اسم فريد مشان ما يتلخبط التكييش
                        ),
                      );
                    } else {
                      Get.snackbar(
                        "تنبيه",
                        "ملف الـ PDF غير متوفر لهذا الدرس",
                        backgroundColor: Colors.redAccent,
                        colorText: Colors.white,
                      );
                    }
                  },
                  child: Container(
                    height: 48.h,
                    width: 292.w,
                    decoration: BoxDecoration(
                      color: MyColor.CardColorForLearnMusic,
                      borderRadius: BorderRadius.all(Radius.circular(8.r)),
                      border: Border.all(
                        color: MyColor.darkMode.withAlpha(80),
                        width: 2.w,
                      ),
                    ),
                    child: Center(
                      child: MyText(
                        yourtext: "Open PDF",
                        fontFamily: "Manrope",
                        fontStyle: FontStyle.normal,
                        textColor: MyColor.darkMode,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
