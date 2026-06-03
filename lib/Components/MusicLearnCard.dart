import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Components/MyText.dart';
import 'package:ouron/Components/PlayMusicWidget.dart';
import 'package:ouron/Components/VideoViewForLearn.dart';
import 'package:ouron/Controller/LearnController.dart';

class Musiclearncard extends StatelessWidget {
  final int index;
  const Musiclearncard({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<Learncontroller>(
      builder: (controller) => Container(
        padding: EdgeInsets.only(left: 36.w, right: 36.w),
        height: 1223.h,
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
              height: 389.h,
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
                  Container(
                    height: 128.h,
                    width: 128.w,
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: BorderRadius.all(Radius.circular(8.r)),
                    ),
                  ),
                  SizedBox(height: 20.h),
                  Container(
                    width: 161.w,
                    height: 23.h,
                    decoration: BoxDecoration(
                      color: MyColor.darkMode.withAlpha(80),
                      borderRadius: BorderRadius.all(Radius.circular(9999.r)),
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
                    yourtext: controller.MusicList[index]["name"],
                    fontFamily: "EBGaramond",
                    fontStyle: FontStyle.normal,
                    textColor: MyColor.ThirdTextColor,
                    fontSize: 30.sp,
                    fontWeight: FontWeight.normal,
                  ),
                  SizedBox(height: 4.h),
                  MyText(
                    yourtext:
                        controller.MusicList[index]["nameOfArtist"] +
                        " - " +
                        controller.MusicList[index]["instrument"],
                    fontFamily: "Manrope",
                    fontStyle: FontStyle.normal,
                    textColor: MyColor.secondTextColor,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.normal,
                  ),
                  CustomAudioPlayerBar(
                    progress: 0.6,
                    currentTime: '3:20',
                    totalTime: '4:50',
                    isPlaying: false,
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
            GetBuilder<Learncontroller>(
              builder: (controller) {
                if (controller.isVideoAvailable) {
                  return VideoView();
                }
                return Center(
                  child: MyText(
                    yourtext: "Video not Available",
                    fontFamily: "Manrope",
                    fontStyle: FontStyle.normal,
                    textColor: MyColor.secondTextColor,
                    fontSize: 16,
                    fontWeight: FontWeight(400),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
