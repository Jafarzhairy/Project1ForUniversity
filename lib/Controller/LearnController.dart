import 'dart:convert';
import 'package:audioplayers/audioplayers.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:ouron/Components/URLFromBackEnd.dart' as URLForBackEnd;
import 'package:ouron/Controller/ControllerAPI.dart';
import 'package:ouron/view/Shared_Pref.dart';

class Learncontroller extends GetxController {
  // 1. إنشاء نسخة واحدة وثابتة لمشغل الصوت لمنع تسريب الذاكرة وتداخل الأصوات
  final AudioPlayer _audioPlayer = AudioPlayer();

  List<bool> isSelected = [true, false];
  int? currentlyPlayingIndex;
  bool isVideoAvailable = false;
  Map<String, dynamic> listOfLessons = {};

  // جلب الـ token بأمان من الـ API Controller
  final ControllerAPI apiController = Get.find<ControllerAPI>();

  @override
  void onInit() {
    super.onInit();

    // 2. استدعاء الدالة تلقائياً بمجرد تشغيل الـ Controller لجلب البيانات فوراً
    getAllLessons();
  }

  @override
  void onClose() {
    // إغلاق مشغل الصوت وتنظيف الذاكرة عند مغادرة الصفحة
    _audioPlayer.dispose();
    super.onClose();
  }

  void selectMusicType(int index) {
    for (int i = 0; i < isSelected.length; i++) {
      isSelected[i] = (i == index);
    }
    update();
  }

  Future<void> togglePlay(String audioPath, int index) async {
    // التأكد أولاً من أن البيانات متوفرة وليست فارغة
    // if (listOfLessons['data'] == null || listOfLessons['data'].isEmpty) return;

    try {
      if (currentlyPlayingIndex == index) {
        // إذا ضغط على نفس الأغنية -> قم بإيقافها مؤقتاً أو نهائياً
        currentlyPlayingIndex = null;
        await _audioPlayer.stop();
      } else {
        // إذا ضغط على أغنية جديدة -> حدد الفهرس الجديد
        currentlyPlayingIndex = index;

        // String path = listOfLessons[index]["audio"];

        if (audioPath.isNotEmpty) {
          // 3. استخدام UrlSource لأن الرابط قادم من الإنترنت وليس من ملفات التطبيق المحلية
          await _audioPlayer.play(UrlSource(audioPath));
        }
      }
    } catch (e) {
      print("Error during audio playback: $e");
    }

    update(); // تحديث الـ GetBuilder في الواجهات
  }

  Future<void> getAllLessons() async {
    try {
      String? token =
          (Shared_Pred.getStringData(key: "token") == null ||
              Shared_Pred.getStringData(key: "token") == "")
          ? (Shared_Pred.getStringData(key: "tokenAG"))
          : Shared_Pred.getStringData(key: "token");
      var response = await http.get(
        Uri.parse("${URLForBackEnd.urlForBack}/get-lessons"),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        listOfLessons = jsonDecode(response.body) as Map<String, dynamic>;
        print("Lessons fetched successfully: ${listOfLessons['data']}");
        update(); // 4. تحديث الواجهة بعد نجاح جلب البيانات من السيرفر ليظهر الـ ListView
      } else {
        print("Failed to fetch lessons. Status code: ${response.statusCode}");
      }
    } catch (e) {
      print("Error fetching lessons: $e");
    }
  }
}
