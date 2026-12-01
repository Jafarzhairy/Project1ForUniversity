import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ouron/Components/MusicLearnCard.dart';
import 'package:ouron/Components/MusicPlayCard.dart';
import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Components/MyText.dart';
import 'package:ouron/Controller/LearnController.dart';
import 'package:ouron/Controller/SettingController/settingController.dart';
import 'package:ouron/Controller/translation.dart';

class Learn extends StatefulWidget {
  const Learn({super.key});

  @override
  State<Learn> createState() => _LearnState();
}

class _LearnState extends State<Learn> {
  // الأفضل استخدام Get.put داخل initState أو مباشرة هنا، وحذف المتغير العام خارج الكلاس
  final Learncontroller controller = Get.put(Learncontroller());

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SettingsController1>(builder: (controller) => 
       Container(
        width: double.infinity,
        height: double.infinity,
        color: MyColor.mainColor,
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                margin: EdgeInsets.only(
                  left:
                      Translation().keys[Get.locale?.languageCode ??
                              'en']?['1Learn'] !=
                          null
                      ? 128.w
                      : 24.w,
                  top: 24.h,
                  right:
                      Translation().keys[Get.locale?.languageCode ??
                              'en']?['1Learn'] !=
                          null
                      ? 24.w
                      : 24.w,
                ),
      
                // 124.w, top: 24.h, right: 24.w),
                child: MyText(
                  yourtext: "1Learn".tr,
                  fontFamily: "EBGaramond",
                  fontStyle: FontStyle.normal,
                  textColor: MyColor.ThirdTextColor,
                  fontSize: 42.sp,
                  fontWeight: FontWeight.normal,
                ),
              ),
              Container(
                margin: EdgeInsets.only(left: 24.w, top: 14.h, right: 24.w),
                child: MyText(
                  yourtext: "2Learn".tr,
                  fontFamily: "Manrope",
                  fontStyle: FontStyle.normal,
                  textColor: MyColor.secondTextColor,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.normal,
                ),
              ),
      
              // 1. توحيد الـ GetBuilder للأزرار لمنع التكرار
              Container(
                margin: EdgeInsets.only(top: 56.h),
                child: GetBuilder<Learncontroller>(
                  builder: (controller) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        MusicTypeButton(
                          index: 0,
                          type: "3Learn".tr,
                          isSelected: controller.isSelected[0],
                          onPressed: () => controller.selectMusicType(0),
                        ),
                        MusicTypeButton(
                          index: 1,
                          type: "4Learn".tr,
                          isSelected: controller.isSelected[1],
                          onPressed: () => controller.selectMusicType(1),
                        ),
                      ],
                    );
                  },
                ),
              ),
      
              // 2. إصلاح حاوي القائمة (تم حذف Expanded الخاطئ)
              Container(
                height: 429.h,
                padding: EdgeInsets.only(left: 24.w, right: 24.w, top: 24.h),
                child: GetBuilder<Learncontroller>(
                  builder: (controller) {
                    final listData =
                        controller.listOfLessons["data"] as List? ?? [];
                    return ListView.builder(
                      itemCount: listData.length,
                      itemBuilder: (context, index) {
                        final item = listData[index];
      
                        if (controller.isSelected[0] == true &&
                            item["type"] == "Arabic") {
                          return Column(
                            children: [
                              Musicplaycard(
                                PDF: File(item["pdf"] ?? ''),
                                index: index,
                                nameOfMusic: item["song"] ?? '',
                                audioPath: item["audio"] ?? '',
                                instrument: item["instrument"] ?? '',
                                difficulty: item["level"] ?? '',
                              ),
                              SizedBox(height: 16.h),
                            ],
                          );
                        } else if (controller.isSelected[1] == true &&
                            item["type"] == "International") {
                          return Column(
                            children: [
                              Musicplaycard(
                                PDF: File(item["pdf"] ?? ''),
                                index: index,
                                nameOfMusic: item["song"] ?? '',
                                audioPath: item["audio"] ?? '',
                                instrument: item["instrument"] ?? '',
                                difficulty: item["level"] ?? '',
                              ),
                              SizedBox(height: 16.h),
                            ],
                          );
                        } else {
                          return SizedBox.shrink(); // Return an empty widget for items that don't match the selected type
                        }
                        // Column(
                        //   children: [
                        //     Musicplaycard(
                        //       index: index,
                        //       nameOfMusic: item["song"] ?? '',
                        //       audioPath: item["audio"] ?? '',
                        //       instrument: item["instrument"] ?? '',
                        //       difficulty: item["level"] ?? '',
                        //     ),
                        //     SizedBox(height: 16.h),
                        //   ],
                        // );
                      },
                    );
                  },
                ),
              ),
      
              SizedBox(height: 24.h),
      
              // 3. عرض كارت التعلم عند تشغيل الموسيقى
              GetBuilder<Learncontroller>(
                builder: (controller) {
                  if (controller.currentlyPlayingIndex != null) {
                    return Musiclearncard(
                      index: controller.currentlyPlayingIndex!,
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// تعديل ويدجت الزر ليكون غبي (Stateless pure) يأخذ حالته من الخارج ومستقل عن الـ GetBuilder داخلياً
class MusicTypeButton extends StatelessWidget {
  final int index;
  final String type;
  final bool isSelected;
  final VoidCallback onPressed;

  const MusicTypeButton({
    super.key,
    required this.type,
    required this.onPressed,
    required this.index,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      padding: EdgeInsets.zero,
      onPressed: onPressed,
      child: Column(
        children: [
          MyText(
            yourtext: type,
            fontFamily: 'Manrope',
            fontStyle: FontStyle.normal,
            textColor: isSelected ? MyColor.darkMode : MyColor.ThirdTextColor,
            fontSize: 12.sp,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
          Container(
            margin: EdgeInsets.only(top: 12.h),
            width: 174.w,
            height: 2.h,
            color: isSelected ? MyColor.darkMode : MyColor.secondTextColor,
          ),
        ],
      ),
    );
  }
}
