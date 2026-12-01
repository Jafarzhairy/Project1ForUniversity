import 'dart:async';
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

  StreamSubscription? _playerCompleteSubscription;

  @override
  void onInit() {
    super.onInit();
    isDisposed = false;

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

  Future pickAudioForUpload() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.audio,
      );

      if (isDisposed) return;

      if (result != null && result.files.isNotEmpty && result.files.first.path != null) {
        String filePath = result.files.first.path!;
        
        selectedAudioFile = File(filePath);
        audioPath = "";
        update(); 

        await Player.release();
        Duration? duration;

        try {
          await Player.setSourceDeviceFile(filePath);
          await Future.delayed(const Duration(milliseconds: 300)); 
          duration = await Player.getDuration();
        } catch (e) {
          print("======== Error Details ========");
          print(e.toString());
        }

        if (duration != null && duration.inSeconds > 30) {
          Get.snackbar(
            "WARNING",
            "You can only upload audio files up to 30 seconds long. This file is ${duration.inSeconds} seconds.",
            backgroundColor: Colors.redAccent,
            colorText: Colors.white,
          );
          
          selectedAudioFile = null;
          update();
          return;
        }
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
    if (isDisposed) return;
    isDisposed = true;

    _playerCompleteSubscription?.cancel();

    try {
      Player.dispose(); 
    } catch (e) {
      print("تم التخلص من المشغل مسبقاً أو حدث خطأ أثناء التخلص: $e");
    }

    super.onClose();
  }

  void clearAudio() async {
    await Player.stop();
    audioPath = "";
    selectedAudioFile = null;
    update();
  }

  void apiForShop() {}
}