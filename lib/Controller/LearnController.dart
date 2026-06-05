import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class Learncontroller extends GetxController {
  List<bool> isSelected = [true, false];
  int? currentlyPlayingIndex;

  List<Map> MusicList = [
    {
      "type": "ARABIC CLASSICAL",
      "audioPath": "arabic_classical.m4a",
      "name": "Ya Habibi Ta'ala",
      "instrument": "OUD",
      "difficulty": "EASY",
      "nameOfArtist": "UMM KULTHUM",
    },
    {
      "type": "ARABIC CLASSICAL",
      "audioPath": "international_hits.m4a",
      "name": "Shape of You",
      "instrument": "PIANO",
      "difficulty": "MEDIUM",
      "nameOfArtist": "DUALIPA",
    },
  ];

  void selectMusicType(int index) {
    for (int i = 0; i < isSelected.length; i++) {
      if (i == index) {
        isSelected[i] = true;
      } else {
        isSelected[i] = false;
      }
    }
    update();
  }

  void togglePlay(int index) {
    if (currentlyPlayingIndex == index) {
      // الحالة الأولى: المستخدم ضغط على نفس الأغنية التي تعمل حالياً
      // إذن نقوم بإيقافها
      currentlyPlayingIndex = null;

      // الكود الفعلي لإيقاف الصوت (إذا كنت تستخدم مكتبة صوتيات)
      // audioPlayer.pause();
    } else {
      // الحالة الثانية: المستخدم ضغط على أغنية جديدة
      currentlyPlayingIndex = index;

      // جلب مسار الصوت للأغنية المطلوبة
      // String path = MusicList[index]["audioPath"];

      // الكود الفعلي لتشغيل الصوت (إذا كنت تستخدم مكتبة صوتيات)
      // audioPlayer.play(AssetSource(path));
    }

    // الأهم: تحديث واجهة المستخدم (تخبر GetBuilder أن يعيد رسم الـ UI)
    update();
  }

  bool isVideoAvailable = false;

  Map<String, dynamic> listOfLessons = {};

  Future<void> getAllLessons() async {
    try {
      var response = await http.get(
        Uri.parse("http://192.168.10.114:8000/api/get-lessons"),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization':
              'Bearer 2|msB1YFzeZbmA5whC6ZW6BIE3HqcWMD1gGCCNLrCk3f110578',
        },
      );

      if (response.statusCode == 200) {
        listOfLessons = jsonDecode(response.body) as Map<String, dynamic>;
        print(
          "Lessons fetched successfully: ${response.body} + ${listOfLessons['data']}",
        );
      } else {
        print(
          "Failed to fetch lessons. Status code: ${response.statusCode} ${response.body}",
        );
      }
    } catch (e) {
      print("Error fetching lessons: $e");
    }
  }
}
