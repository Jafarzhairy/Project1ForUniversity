import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/state_manager.dart';
import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Components/MyText.dart';
import 'package:ouron/Controller/LearnController.dart';

Learncontroller learnController = Get.put(Learncontroller());

class Musicplaycard extends StatelessWidget {
  final int index;
  final String nameOfMusic;
  final String audioPath;
  final String instrument;
  final String difficulty;

  const Musicplaycard({
    super.key,
    required this.nameOfMusic,
    required this.audioPath,
    required this.instrument,
    required this.difficulty,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return GetBuilder<Learncontroller>(
      init: Learncontroller(),
      builder: (controller) {
        bool isPlaying = controller.currentlyPlayingIndex == index;
        return Container(
          padding: EdgeInsetsDirectional.only(start: 0.w),
          width: 358.w,
          height: 92.h,
          decoration: BoxDecoration(
            color: isPlaying
                ? MyColor.darkMode.withAlpha(40)
                : MyColor.CardColorForPalyMusic,
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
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

              Container(
                margin: EdgeInsetsDirectional.only(
                  start: 24.w,
                  top: 20.h,
                  end: 120.w,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MyText(
                      yourtext: nameOfMusic,
                      fontFamily: "EBGaramond",
                      fontStyle: FontStyle.normal,
                      textColor: MyColor.ThirdTextColor,
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w400,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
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
                          fontSize: 20.sp,
                          fontWeight: FontWeight.normal,
                        ),
                        MyText(
                          yourtext: "$difficulty",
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
              IconButton(
                onPressed: () {
                  learnController.togglePlay(index);
                },

                icon: isPlaying
                    ? Icon(
                        Icons.graphic_eq,
                        size: 30.r,
                        color: MyColor.darkMode,
                      )
                    : Icon(
                        Icons.play_circle_outline,
                        size: 30.r,
                        color: MyColor.secondTextColor,
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
}
