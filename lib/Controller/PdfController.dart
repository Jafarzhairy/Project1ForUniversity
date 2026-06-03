import 'dart:io';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';

class PdfBackendController extends GetxController {
  RxString filePath = "".obs;
  RxBool isLoading = false.obs;

  // دالة لجلب الـ PDF من الرابط (Backend API)
  Future<void> fetchPdfFromApi(String url, String fileName) async {
    try {
      isLoading.value = true;

      // 1. تحديد مسار الحفظ في الجهاز (لتجنب التحميل المتكرر)
      final dir = await getApplicationDocumentsDirectory();
      final file = File("${dir.path}/$fileName.pdf");

      // 2. التحقق إذا كان الملف موجود مسبقاً
      if (await file.exists()) {
        filePath.value = file.path;
      } else {
        // 3. إذا لم يكن موجوداً، نقوم بتحميله
        final response = await http.get(Uri.parse(url));
        if (response.statusCode == 200) {
          await file.writeAsBytes(response.bodyBytes);
          filePath.value = file.path;
        } else {
          throw "Error fetching PDF";
        }
      }
    } catch (e) {
      Get.snackbar("خطأ", "فشل في عرض ملف الـ PDF");
    } finally {
      isLoading.value = false;
    }
  }
}
