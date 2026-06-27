import 'package:get/get.dart';
import 'package:video_player/video_player.dart';

class DisplayVideoController extends GetxController {
  VideoPlayerController? videoPlayerController;

  RxBool isInitialized = false.obs;
  RxBool isPlaying = false.obs;

  // دالة تهيئة الفيديو من رابط إنترنت (URL)
  Future<void> initializeVideo(String videoUrl) async {
    // 🌟 1. هاد السطر رح يطبعلك الرابط بالكونسول عشان تتأكد إذا صح أو ناقصه الـ Domain
    print("========== VIDEO URL IS: $videoUrl ==========");

    // 🌟 2. حماية: إذا كان الرابط فاضي أو null لا تحاول تشغله
    if (videoUrl.isEmpty || videoUrl == "null") {
      print("No video provided");
      return; 
    }

    videoPlayerController = VideoPlayerController.networkUrl(
      Uri.parse(videoUrl),
    );

    try {
      await videoPlayerController!.initialize();
      isInitialized.value = true;

      videoPlayerController!.addListener(() {
        if (videoPlayerController!.value.isInitialized) {
          if (videoPlayerController!.value.isPlaying != isPlaying.value) {
            isPlaying.value = videoPlayerController!.value.isPlaying;
          }
          if (videoPlayerController!.value.position >=
                  videoPlayerController!.value.duration &&
              videoPlayerController!.value.duration != Duration.zero) {
            isPlaying.value = false;
            videoPlayerController!.pause();
            videoPlayerController!.seekTo(Duration.zero);
          }
        }
      });
    } catch (e) {
      // 🌟 3. هاد السطر رح يطبعلك الخطأ البرمجي الحقيقي بالكونسول (مهم جداً)
      print("========== VIDEO ERROR: $e ==========");
      Get.snackbar("Error", "Cannot load video"); 
    }
  }

  // دالة التشغيل والإيقاف للزر
  void toggleVideo() {
    if (videoPlayerController != null && isInitialized.value) {
      if (videoPlayerController!.value.isPlaying) {
        videoPlayerController!.pause();
      } else {
        videoPlayerController!.play();
      }
    }
  }

  // تنظيف الذاكرة لما تطلع من الصفحة
  @override
  void onClose() {
    videoPlayerController?.dispose();
    super.onClose();
  }
}
