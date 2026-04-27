import 'dart:io';
import 'package:audioplayers/audioplayers.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AudioController extends GetxController {
  final AudioPlayer Player = AudioPlayer();
  String audioPath = ""; // بيتحكم بالصوت اللي شغال حالياً (القديم والجديد)

  // ====== الإضافات الجديدة لرفع الملف ======
  File? selectedAudioFile; // هذا المتغير اللي رح تبعته للباك إند بعدين

  @override
  void onInit() {
    super.onInit();
    Player.onPlayerComplete.listen((event) {
      audioPath = "";
      update(); // تحديث الواجهة لما يخلص الصوت
    });
  }

  // ====== الدالة القديمة (مع تعديل بسيط جداً لتدعم الملفات المحلية) ======
  void toggleAudio(String path) async {
    if (audioPath == path) {
      await Player.stop();
      audioPath = "";
    } else {
      await Player.stop(); 
      if (path.startsWith('http')) {
        await Player.play(UrlSource(path)); 
      } else if (path.startsWith('/') || path.startsWith('file://')) {
        
        await Player.play(DeviceFileSource(path)); 
      } else {
        await Player.play(AssetSource(path)); 
      }
      audioPath = path;
    }
    update();
  }

 
  Future<void> pickAudioForUpload() async {
    try {
     FilePickerResult? result = await FilePicker.pickFiles(
  type: FileType.audio,
);

      if (result != null) {
        String filePath = result.files.single.path!;
        
    
        await Player.setSourceDeviceFile(filePath);
        Duration? duration = await Player.getDuration();

        if (duration != null && duration.inSeconds > 30) {
          Get.snackbar(
          "WARNING", 
            "you can only upload audio files up to 30 seconds long. This file is ${duration.inSeconds} seconds.",
            backgroundColor: Colors.redAccent, colorText: Colors.white,
          );
          return;
        }

        // 3. إذا اجتاز الفحص، بنحفظه عشان الرفع
        selectedAudioFile = File(filePath);
        
        // نوقف أي صوت شغال عشان ما يصير تداخل
        await Player.stop();
        audioPath = "";
        
        update(); // تحديث الشاشة
      }
    } catch (e) {
      Get.snackbar("ERROR", "An error occurred while selecting the file: $e");
    }
  }

  // دالة مسح الملف إذا غير رأيه
  void removePickedAudio() async {
    // إذا كان عم يسمعه وحذفه، بنوقف الصوت
    if (selectedAudioFile != null && audioPath == selectedAudioFile!.path) {
      await Player.stop();
      audioPath = "";
    }
    selectedAudioFile = null;
    update();
  }

  @override
  void onClose() {
    Player.dispose();
    super.onClose();
  }
}