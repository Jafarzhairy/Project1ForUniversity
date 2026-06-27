import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Components/MyText.dart';
import 'package:ouron/Components/button_helper.dart';

// تأكد من مسارات الكونترولرات عندك
import 'package:ouron/Controller/AudioController.dart';
import 'package:ouron/Controller/ControllerimagePicker.dart';
import 'package:ouron/Controller/VideoController.dart';
import 'package:video_player/video_player.dart';

// 🌟 حولناها لـ StatelessWidget لأن GetX هو اللي عم يدير الحالة
class AddAudio extends StatelessWidget {
  const AddAudio({super.key});

  @override
  Widget build(BuildContext context) {
    // 🌟 استدعاء الكونترولرات اللي بنحتاجها بهاد القسم تحديداً
    final AudioController audioCtrl = Get.find<AudioController>();
    final ControllerimagePicker imageCtrl = Get.find<ControllerimagePicker>();
    final VideoController videoController = Get.find<VideoController>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ==========================================
        // 1. قسم إضافة الصوت
        // ==========================================
        MyText(
          yourtext:
              "Instrument's Audio (Not More Than 30 Seconds)", // 💡 صلحتلك الإملاء (Instrument)
          fontFamily: "Manrope",
          fontStyle: FontStyle.normal,
          textColor: MyColor.colorForTextListAddNewInstrumentInSellInDark,
          fontSize: 15.sp,
          fontWeight: FontWeight.w800,
        ),
        SizedBox(height: 15.h),

        SizedBox(
          width: 300.w,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              InkWell(
                onTap: () {
                  audioCtrl
                      .pickAudioForUpload(); // 👈 استخدام الكونترولر المجلوب
                },
                child: buttonHelper(
                  high: 50.h,
                  width: 280.w,
                  color: const Color(0xffD4AF37),
                  text: "Add Audio",
                  textsize: 16.sp,
                  BorderColor: const Color(0xffD4AF37),
                  textcolor: Colors.white,
                ),
              ),
              GetBuilder<AudioController>(
                builder: (audioController) {
                  if (audioController.selectedAudioFile == null) {
                    return const SizedBox.shrink();
                  }

                  String fileName = audioController.selectedAudioFile!.path
                      .split('/')
                      .last;
                  String filePath = audioController.selectedAudioFile!.path;
                  bool isPlaying = audioController.audioPath == filePath;

                  return Padding(
                    padding: EdgeInsets.only(top: 16.h),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            IconButton(
                              icon: Icon(
                                isPlaying
                                    ? Icons.pause_circle_filled
                                    : Icons.play_circle_filled,
                                color: const Color(0xffD4AF37),
                                size: 30.sp,
                              ),
                              onPressed: () {
                                audioController.toggleAudio(filePath);
                              },
                            ),
                            SizedBox(width: 8.w),
                            SizedBox(
                              width:
                                  150.w, // حماية عشان النص ما يطلع برا الشاشة
                              child: Text(
                                fileName,
                                style: TextStyle(
                                  color: MyColor.colorForTextInSellInDark,
                                  fontSize: 14.sp,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                        IconButton(
                          icon: const Icon(Icons.cancel, color: Colors.red),
                          onPressed: () {
                            audioController.removePickedAudio();
                          },
                        ),
                      ],
                    ),
                  );
                },
              ),

              SizedBox(height: 10.h),

              // ==========================================
              // 2. قسم إضافة الفيديو
              // ==========================================
              MyText(
                yourtext: "Instrument's video (Not More Than 30 Seconds)",
                fontFamily: "Manrope",
                fontStyle: FontStyle.normal,
                textColor: MyColor.colorForTextListAddNewInstrumentInSellInDark,
                fontSize: 15.sp,
                fontWeight: FontWeight.w800,
              ),
              SizedBox(height: 15.h),

              Obx(() {
                // إذا ما في فيديو، بنعرض الزر
                if (imageCtrl.selectedVideo.value == null) {
                  return InkWell(
                    onTap: () async {
                      imageCtrl
                          .showVideoPickerOptions(); // 👈 استخدام الكونترولر
                    },
                    child: buttonHelper(
                      high: 50.h,
                      width: 280.w,
                      color: const Color(0xffD4AF37),
                      text: "Add Video",
                      textsize: 16.sp,
                      BorderColor: const Color(0xffD4AF37),
                      textcolor: Colors.white,
                    ),
                  );
                } else {
                  // إذا تم اختيار فيديو، بنعرض مشغل الفيديو
                  if (!videoController.isInitialized.value &&
                      videoController.videoPlayerController == null) {
                    videoController
                        .initializeVideo(imageCtrl.selectedVideo.value!)
                        .then((isSuccess) {
                          if (isSuccess == false) {
                            Future.delayed(Duration.zero, () {
                              imageCtrl.selectedVideo.value = null;
                            });
                          }
                        });
                  }

                  if (imageCtrl.selectedVideo.value == null) {
                    return const SizedBox();
                  }

                  String fileName = imageCtrl.selectedVideo.value!.path
                      .split('/')
                      .last;

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Obx(() {
                        if (!videoController.isInitialized.value) {
                          return const Padding(
                            padding: EdgeInsets.all(20.0),
                            child: CircularProgressIndicator(
                              color: Color(0xffD4AF37),
                            ),
                          );
                        }
                        return Container(
                          width: 280.w,
                          height: 280.h,
                          decoration: BoxDecoration(
                            border: Border.all(color: const Color(0xffD4AF37)),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          clipBehavior: Clip.hardEdge,
                          child: ClipRRect(
                            borderRadius: BorderRadius.all(
                              Radius.circular(12.r),
                            ),
                            child: AspectRatio(
                              aspectRatio: videoController
                                  .videoPlayerController!
                                  .value
                                  .aspectRatio,
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  VideoPlayer(
                                    videoController.videoPlayerController!,
                                  ),
                                  IconButton(
                                    icon: Icon(
                                      videoController.isPlaying.value
                                          ? Icons.pause_circle_filled
                                          : Icons.play_circle_filled,
                                      color: Colors.white.withOpacity(0.8),
                                      size: 50.sp,
                                    ),
                                    onPressed: () {
                                      videoController.toggleVideo();
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }),
                      SizedBox(height: 10.h),
                      Container(
                        width: 280.w,
                        padding: EdgeInsets.symmetric(
                          horizontal: 12.w,
                          vertical: 8.h,
                        ),
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 50, 45, 45),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                fileName,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 14.sp,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.cancel, color: Colors.red),
                              onPressed: () {
                                videoController.stopAndClear();
                                imageCtrl.removeVideo();
                              },
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                }
              }),
            ],
          ),
        ),
      ],
    );
  }
}
