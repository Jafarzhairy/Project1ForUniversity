import 'dart:async'; // تأكد من استدعاء هذه المكتبة
import 'dart:io';
import 'package:audioplayers/audioplayers.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AudioController extends GetxController {
  final AudioPlayer Player = AudioPlayer();
  String audioPath = "";
  File? selectedAudioFile;
  bool isDisposed = false;

  // 1. أضفنا هذا المتغير لحفظ الاشتراك في الـ Stream
  StreamSubscription? _playerCompleteSubscription;

  @override
  void onInit() {
    super.onInit();
    isDisposed = false;

    // 2. قمنا بإسناد الاستماع للمتغير
    _playerCompleteSubscription = Player.onPlayerComplete.listen((event) {
      if (isDisposed) return;
      audioPath = "";
      update();
    });
  }

  void toggleAudio(String path) async {
    print("============== الرابط اللي عم يوصل للمشغل هو: ==============");
    print(path);
    print("==========================================================");

    if (path.isEmpty) {
      Get.snackbar("تنبيه", "لا يوجد ملف صوتي متاح لهذا المنتج");
      return;
    }

    try {
      if (audioPath == path) {
        await Player.stop();
        audioPath = "";
      } else {
        if (isDisposed) return;

        if (audioPath.isNotEmpty) {
          await Player.stop();
        }

        if (path.startsWith('http') || path.startsWith('https')) {
          await Player.play(UrlSource(path));
        } else if (path.startsWith('/') || path.startsWith('file://')) {
          await Player.play(DeviceFileSource(path));
        } else {
          await Player.play(AssetSource(path));
        }

        audioPath = path;
      }
      update();
    } catch (e) {
      audioPath = "";
      update();

      Get.snackbar(
        "خطأ في التشغيل",
        "حدثت مشكلة في مشغل الصوت، يرجى المحاولة مرة أخرى.",
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
    }
  }

  Future<void> pickAudioForUpload() async {
    try {
      FilePickerResult? result = await FilePicker.pickFiles(
        type: FileType.audio,
      );

      if (isDisposed) return;

      if (result != null) {
        String filePath = result.files.single.path!;
        await Player.release();
        Duration? duration;

        try {
          await Player.setSourceDeviceFile(filePath);
          duration = await Player.getDuration();
        } catch (e) {
          print("======== Error Details ========");
          print(e.toString());
          print("===============================");

          Get.snackbar(
            "تنبيه",
            "عذراً، لا يمكن قراءة هذا الملف. قد يكون معطوباً أو بصيغة غير مدعومة.",
            backgroundColor: Colors.orange,
            colorText: Colors.white,
          );
          return;
        }

        if (duration != null && duration.inSeconds > 30) {
          // أضفنا التحقق من null للأمان
          Get.snackbar(
            "WARNING",
            "you can only upload audio files up to 30 seconds long. This file is ${duration.inSeconds} seconds.",
            backgroundColor: Colors.redAccent,
            colorText: Colors.white,
          );
          return;
        }

        selectedAudioFile = File(filePath);
        await Player.stop();
        audioPath = "";
        update();
      }
    } catch (e) {
      if (!isDisposed) {
        Get.snackbar("ERROR", "An error occurred while selecting the file: $e");
      }
    }
  }

  void removePickedAudio() async {
    if (selectedAudioFile != null && audioPath == selectedAudioFile!.path) {
      await Player.stop();
      audioPath = "";
    }
    selectedAudioFile = null;
    update();
  }

  @override
  void onClose() {
    // 1. إذا تم التخلص منه مسبقاً، لا تفعل شيئاً (حماية من استدعاء GetX المزدوج)
    if (isDisposed) return;
    isDisposed = true;

    // 2. إلغاء الاستماع
    _playerCompleteSubscription?.cancel();

    // 3. نستخدم try-catch لتجاهل الخطأ إذا كان المشغل قد تم تدميره مسبقاً في الخلفية
    try {
      Player.dispose(); // التخلص المباشر بدون await stop
    } catch (e) {
      print("تم التخلص من المشغل مسبقاً أو حدث خطأ أثناء التخلص: $e");
    }

    super.onClose();
  }

  // ==========================================
  // دالة لتفريغ الصوت بعد التنفيذ بنجاح
  // ==========================================
  void clearAudio() async {
    // 1. إيقاف المشغل إذا كان في صوت شغال حالياً
    await Player.stop();

    // 2. تفريغ المسار والملف المختار
    audioPath = "";
    selectedAudioFile = null;

    // 3. تحديث الواجهة لتختفي أيقونة الصوت المختار
    update();
  }
  void apiForShop() {}
}
