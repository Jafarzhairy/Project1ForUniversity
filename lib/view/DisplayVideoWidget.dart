import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ouron/Controller/DisplayVideoController.dart';
import 'package:ouron/Controller/SettingController/settingController.dart';
import 'package:video_player/video_player.dart';
// لا تنسَ تعمل import لملف الكونترولر الجديد هون
// import 'path_to_your/DisplayVideoController.dart'; 

class DisplayVideoWidget extends StatelessWidget {
  final String videoUrl;
  
  DisplayVideoWidget({Key? key, required this.videoUrl}) : super(key: key) {
    // هون رح يستدعي الكونترولر الجديد تبع العرض بدون ما يقرب ع تبع الرفع
    final controller = Get.put(DisplayVideoController(), tag: videoUrl);
    controller.initializeVideo(videoUrl);
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<DisplayVideoController>(tag: videoUrl);

    return GetBuilder<SettingsController1>(builder: (controller1) => 
      Obx(() {
        // 1. حالة التحميل (بينما يجهز الفيديو)
        if (!controller.isInitialized.value) {
          return Container(
            width: 280.w,
            height: 280.h,
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xffD4AF37)),
              borderRadius: BorderRadius.circular(12.r),
            ),
            alignment: Alignment.center,
            child: const CircularProgressIndicator(
              color: Color(0xffD4AF37),
            ),
          );
        }
      
        // 2. حالة العرض (الفيديو جاهز)
        return Container(
          width: 280.w,
          height: 280.h,
          decoration: BoxDecoration(
            border: Border.all(color: const Color(0xffD4AF37)),
            borderRadius: BorderRadius.circular(12.r),
          ),
          clipBehavior: Clip.hardEdge,
          child: ClipRRect(
            borderRadius: BorderRadius.all(Radius.circular(12.r)),
            child: AspectRatio(
              aspectRatio: controller.videoPlayerController!.value.aspectRatio,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  VideoPlayer(controller.videoPlayerController!),
                  
                  IconButton(
                    icon: Icon(
                      controller.isPlaying.value
                          ? Icons.pause_circle_filled
                          : Icons.play_circle_filled,
                      color: Colors.white.withOpacity(0.8),
                      size: 50.sp,
                    ),
                    onPressed: () {
                      controller.toggleVideo();
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }
}