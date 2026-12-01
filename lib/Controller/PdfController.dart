import 'dart:io';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:ouron/view/Shared_Pref.dart'; // 🌟 تأكد من مسار الـ SharedPreferences تبعك

class PdfBackendController extends GetxController {
  RxString filePath = "".obs;
  RxBool isLoading = false.obs;

  // دالة لجلب الـ PDF من الرابط (Backend API)
  Future<void> fetchPdfFromApi(String url, String fileName) async {
    try {
      filePath.value = "";
      isLoading.value = true;

      print("🌐 جاري محاولة تحميل الـ PDF من الرابط: $url");

      // 1. معالجة الرابط (إذا كان الباك إند باعت مسار ناقص بدون http)
      String finalUrl = url;
      if (!url.startsWith('http')) {
        // إذا كان ناقص، ضيف الـ IP تبع السيرفر
        // عدّل الرابط حسب الـ baseUrl تبعك
        finalUrl = "http://192.168.1.110:8000/storage/" + url.replaceFirst('/storage/', ''); 
        print("🔗 تم تعديل الرابط إلى: $finalUrl");
      }

      // 2. تحديد مسار الحفظ في الجهاز
      final dir = await getApplicationDocumentsDirectory();
      final file = File("${dir.path}/$fileName.pdf");

      // 3. 🌟 السحر هون (تنظيف الملفات الخربانة): 
      // إذا الملف موجود بس حجمه أقل من 2 كيلوبايت، يعني غالباً رسالة خطأ مو PDF حقيقي، منمسحه!
      if (await file.exists()) {
        int fileSize = await file.length();
        if (fileSize < 2000) { 
          await file.delete();
          print("🗑️ تم حذف ملف PDF تالف ومحاولة تحميله من جديد.");
        }
      }

      // 4. التحقق والتحميل
      if (await file.exists()) {
        print("✅ الملف موجود مسبقاً في الجهاز، سيتم عرضه مباشرة.");
        filePath.value = file.path;
      } else {
        print("⏳ الملف غير موجود، جاري التحميل من السيرفر...");
        
        // 🌟 5. جلب التوكن لإرساله مع الطلب
        String? token = Shared_Pred.getStringData(key: "token") ?? Shared_Pred.getStringData(key: "tokenAG");

        final response = await http.get(
          Uri.parse(finalUrl),
          headers: {
            "Authorization": "Bearer $token", // 👈 إرسال التوكن
            "Accept": "application/pdf", 
          }
        );

        if (response.statusCode == 200) {
          // تأكدنا إنو السيرفر رد بملف نظامي
          await file.writeAsBytes(response.bodyBytes);
          filePath.value = file.path;
          print("🎉 تم تحميل وحفظ الـ PDF بنجاح!");
        } else {
          print("❌ خطأ من السيرفر: ${response.statusCode}");
          print("❌ تفاصيل الخطأ: ${response.body}");
          throw "Error fetching PDF from Server";
        }
      }
    } catch (e) {
      print("❌ استثناء (Exception) في الـ PDF: $e");
      Get.snackbar("خطأ", "فشل في عرض ملف الـ PDF. تأكد من الرابط أو الاتصال.");
    } finally {
      isLoading.value = false;
    }
  }
}