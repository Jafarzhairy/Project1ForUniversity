import 'dart:io';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';

class VideoController extends GetxController {
  // الكنترولر الأساسي تبع مكتبة الفيديو
  VideoPlayerController? videoPlayerController;

  // متغيرات تتبعية (Rx) عشان تتحدث الواجهة فوراً
  RxBool isInitialized = false.obs; // هل الفيديو صار جاهز للعرض؟
  RxBool isPlaying = false.obs; // هل الفيديو عم يشتغل حالياً؟

  // 1. دالة تهيئة الفيديو (بتاخد ملف الفيديو اللي اختاره المستخدم)
  Future<void> initializeVideo(File videoFile) async {
    // إذا كان في فيديو قديم بالذاكرة، بنحذفه أول عشان ما يصير تعليق
    if (videoPlayerController != null) {
      await videoPlayerController!.dispose();
    }

    // تصفير الحالات
    isInitialized.value = false;
    isPlaying.value = false;

    // ربط الكنترولر بالملف
    videoPlayerController = VideoPlayerController.file(videoFile);

    try {
      // انتظار تهيئة الفيديو (تحميل البيانات الأساسية مثل الطول والعرض)
      await videoPlayerController!.initialize();
      isInitialized.value = true;

      // إضافة مراقب (Listener) عشان يربط حالة زر التشغيل مع الواجهة
      videoPlayerController!.addListener(() {
        if (videoPlayerController!.value.isPlaying != isPlaying.value) {
          isPlaying.value = videoPlayerController!.value.isPlaying;
        }
      });
    } catch (e) {
      Get.snackbar(
        "خطأ",
        "حدثت مشكلة أثناء محاولة قراءة الفيديو.",
        snackPosition: SnackPosition.BOTTOM,
      );
      print("Error Initializing Video: $e");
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
