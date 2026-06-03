import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';

class VideoController extends GetxController {
  // الكنترولر الأساسي تبع مكتبة الفيديو
  VideoPlayerController? videoPlayerController;

  // متغيرات تتبعية (Rx) عشان تتحدث الواجهة فوراً
  RxBool isInitialized = false.obs; // هل الفيديو صار جاهز للعرض؟
  RxBool isPlaying = false.obs; // هل الفيديو عم يشتغل حالياً؟
  File? video ;
  // 1. دالة تهيئة الفيديو (بتاخد ملف الفيديو اللي اختاره المستخدم)
  // 1. دالة تهيئة الفيديو (بتاخد ملف الفيديو اللي اختاره المستخدم)
  // 1. غيرنا void إلى bool
  Future<bool> initializeVideo(File videoFile) async {
    video = videoFile;

    if (videoPlayerController != null) {
      await videoPlayerController!.dispose();
    }

    isInitialized.value = false;
    isPlaying.value = false;
    videoPlayerController = VideoPlayerController.file(videoFile);

    try {
      await videoPlayerController!.initialize();

      if (videoPlayerController!.value.duration.inSeconds > 30) {
        Get.snackbar(
          "WARNING",
          "you can only upload audio files up to 30 seconds long. This file is ${videoPlayerController!.value.duration.inSeconds} seconds.",
          backgroundColor: Colors.redAccent,
          colorText: Colors.white,
        );

        stopAndClear();
        return false; // 🌟 (مهم جداً) رجعنا false لنخبر الواجهة إنو الفيديو انرفض
      }

      isInitialized.value = true;
      videoPlayerController!.addListener(() {
        if (videoPlayerController!.value.isPlaying != isPlaying.value) {
          isPlaying.value = videoPlayerController!.value.isPlaying;
        }
      });

      return true; // 🌟 الفيديو انقبل واشتغل تمام
    } catch (e) {
      Get.snackbar("خطأ", "حدثت مشكلة أثناء محاولة قراءة الفيديو.");
      return false; // 🌟 في حال صار إيرور كمان نرجع false
    }
  }

  // 2. دالة التشغيل والإيقاف المؤقت (الكبسة تبع الواجهة)
  void toggleVideo() {
    if (videoPlayerController != null && isInitialized.value) {
      if (videoPlayerController!.value.isPlaying) {
        videoPlayerController!.pause();
      } else {
        videoPlayerController!.play();
      }
    }
  }

  // 3. دالة إيقاف وتصفير الفيديو (إذا المستخدم مسح الفيديو)
  // 3. دالة إيقاف وتصفير الفيديو (إذا المستخدم مسح الفيديو)
  void stopAndClear() {
    if (videoPlayerController != null) {
      videoPlayerController!.pause(); // إيقاف التشغيل
      videoPlayerController!
          .dispose(); // تنظيف الذاكرة بالكامل من الفيديو القديم
      videoPlayerController =
          null; // 🌟 هاد السطر السحري اللي بيخلي الواجهة ترجع تشتغل
    }
    isInitialized.value = false;
    isPlaying.value = false;
  }

  // 4. أهم خطوة: تفريغ الذاكرة لما تتسكر الشاشة
  @override
  void onClose() {
    videoPlayerController?.dispose();
    super.onClose();
  }
}
