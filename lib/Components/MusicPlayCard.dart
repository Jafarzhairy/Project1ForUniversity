import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/state_manager.dart';
import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Components/MyText.dart';
import 'package:ouron/Controller/AudioController.dart';
import 'package:ouron/Controller/LearnController.dart';
import 'package:ouron/Controller/SettingController/settingController.dart';

class Musicplaycard extends StatelessWidget {
  final int index;
  final String nameOfMusic;
  final String audioPath;
  final String instrument;
  final String difficulty;
  final File PDF;

  const Musicplaycard({
    super.key,
    required this.nameOfMusic,
    required this.audioPath,
    required this.instrument,
    required this.difficulty,
    required this.index,
    required this.PDF,
  });

  @override
  Widget build(BuildContext context) {
    // AudioController audioController = Get.find<AudioController>();
    // نستخدم find للوصول للكونترولر المحقون مسبقاً في ملف الـ Learn الرئيسي
    return GetBuilder<Learncontroller>(
      builder: (controller) {
        bool isPlaying = controller.currentlyPlayingIndex == index;

        return GetBuilder<SettingsController1>(
          builder: (controller1) => Container(
            width: 358.w,
            height: 92.h,
            decoration: BoxDecoration(
              color: isPlaying
                  ? MyColor.darkMode.withAlpha(40)
                  : MyColor.CardColorForPalyMusic,
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Row(
              children: [
                // الشريط الجانبي الأزرق/الداكن عند التشغيل
                if (isPlaying)
                  Container(
                    width: 6.w,
                    height: 92.h,
                    decoration: BoxDecoration(
                      color: MyColor.darkMode,
                      borderRadius: BorderRadiusDirectional.only(
                        topStart: Radius.circular(12.r),
                        bottomStart: Radius.circular(12.r),
                      ),
                    ),
                  ),

                // تغليف النصوص بـ Expanded لجعلها تأخذ المساحة المتاحة بأمان دون Overflow
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 12.h,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        MyText(
                          yourtext: nameOfMusic,
                          fontFamily: "EBGaramond",
                          fontStyle: FontStyle.normal,
                          textColor: MyColor.ThirdTextColor,
                          fontSize: 20.sp,
                          fontWeight: FontWeight.w400,
                        ),
                        SizedBox(height: 4.h),
                        Row(
                          children: [
                            MyText(
                              yourtext: instrument,
                              fontFamily: "Manrope",
                              fontStyle: FontStyle.normal,
                              textColor: MyColor.secondTextColor,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.normal,
                            ),
                            MyText(
                              yourtext: " - ",
                              fontFamily: "Manrope",
                              fontStyle: FontStyle.normal,
                              textColor: MyColor.secondTextColor,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.normal,
                            ),
                            MyText(
                              yourtext: difficulty,
                              fontFamily: "Manrope",
                              fontStyle: FontStyle.normal,
                              textColor: MyColor.secondTextColor,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.normal,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                // زر التشغيل والإيقاف في أقصى اليمين
                Padding(
                  padding: EdgeInsets.only(bottom: 16.w),
                  child: IconButton(
                    onPressed: () {
                      print("audioPath: $audioPath, index: $index");
                      controller.togglePlay(audioPath, index);
                      // audioController.toggleAudio( audioPath);
                    },
                    icon: Icon(
                      isPlaying ? Icons.graphic_eq : Icons.play_circle_outline,
                      size: 30.r,
                      color: isPlaying
                          ? MyColor.darkMode
                          : MyColor.secondTextColor,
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
