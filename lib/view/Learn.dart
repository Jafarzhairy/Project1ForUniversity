import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ouron/Components/MusicLearnCard.dart';
import 'package:ouron/Components/MusicPlayCard.dart';
import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Components/MyText.dart';
import 'package:ouron/Controller/LearnController.dart';

Learncontroller learnController = Get.put(Learncontroller());

class Learn extends StatefulWidget {
  const Learn({super.key});

  @override
  State<Learn> createState() => _LearnState();
}

class _LearnState extends State<Learn> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      color: MyColor.mainColor,
      child: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              margin: EdgeInsets.only(left: 24.w, top: 24.h, right: 24.w),
              child: MyText(
                yourtext: "Mastery & Tradition",
                fontFamily: "EBGaramond",
                fontStyle: FontStyle.normal,
                textColor: MyColor.ThirdTextColor,
                fontSize: 42.sp,
                fontWeight: FontWeight.normal,
              ),
            ),
            Container(
              margin: EdgeInsets.only(left: 8.w, top: 14.h, right: 24.w),
              child: MyText(
                yourtext:
                    "Journey through the delicate nuances of\nclassical composition. From the intricate\nmaqams of the Orient to the structured\nelegance of Western masterpieces.",
                fontFamily: "Manrope",
                fontStyle: FontStyle.normal,
                textColor: MyColor.secondTextColor,
                fontSize: 16.sp,
                fontWeight: FontWeight.normal,
              ),
            ),
            Container(
              margin: EdgeInsets.only(top: 56.h),
              child: Row(
                spacing: 0.w,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GetBuilder<Learncontroller>(
                    init: Learncontroller(),
                    builder: (controller) {
                      return MusicTypeButton(
                        index: 0,
                        type: "ARABIC CLASSICAL",
                        onPressed: () {
                          controller.getAllLessons();
                          controller.selectMusicType(0);
                        },
                      );
                    },
                  ),
                  GetBuilder<Learncontroller>(
                    builder: (controller) {
                      return MusicTypeButton(
                        index: 1,
                        type: "INTERNATIONAL HITS",
                        onPressed: () {
                          controller.selectMusicType(1);
                        },
                      );
                    },
                  ),
                ],
              ),
            ),
            Container(
              height: 429.h,
              child: Expanded(
                child: GetBuilder<Learncontroller>(
                  builder: (controller) => Center(
                    child: Padding(
                      padding: EdgeInsets.only(
                        left: 24.0.w,
                        right: 24.0.w,
                        top: 24.0.h,
                      ),
                      child: ListView.builder(
                        itemBuilder: (context, index) => Column(
                          children: [
                            Musicplaycard(
                              index: index,
                              nameOfMusic: controller.MusicList[index]["name"],
                              audioPath:
                                  controller.MusicList[index]["audioPath"],
                              instrument:
                                  controller.MusicList[index]["instrument"],
                              difficulty:
                                  controller.MusicList[index]["difficulty"],
                            ),
                            SizedBox(height: 16.h),
                          ],
                        ),
                        itemCount: controller.MusicList.length,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 24.h),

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
    );
  }
}

class MusicTypeButton extends StatelessWidget {
  final int index;
  final String type;
  final VoidCallback onPressed;
  const MusicTypeButton({
    super.key,
    required this.type,
    required this.onPressed,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return GetBuilder<Learncontroller>(
      builder: (controller) {
        return MaterialButton(
          padding: EdgeInsets.zero,
          onPressed: onPressed,
          child: Column(
            children: [
              Container(
                child: MyText(
                  yourtext: type,
                  fontFamily: 'Manrope',
                  fontStyle: FontStyle.normal,
                  textColor: controller.isSelected[index]
                      ? MyColor.darkMode
                      : MyColor.ThirdTextColor,
                  fontSize: 12.sp,
                  fontWeight: controller.isSelected[index]
                      ? FontWeight.bold
                      : FontWeight.normal,
                ),
              ),

              Container(
                margin: EdgeInsets.only(top: 12.h),
                width: 174.w,
                height: 2.h,
                color: controller.isSelected[index]
                    ? MyColor.darkMode
                    : MyColor.secondTextColor,
              ),
            ],
          ),
        );
      },
    );
  }
}
