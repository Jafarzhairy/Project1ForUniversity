import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:get/get.dart';
import 'package:ouron/Controller/PdfController.dart'; // تأكد من المسار
import 'package:ouron/Components/MyColor.dart';

class PdfViewerScreen extends StatefulWidget {
  final String pdfUrl;
  final String fileName;

  const PdfViewerScreen({super.key, required this.pdfUrl, required this.fileName});

  @override
  State<PdfViewerScreen> createState() => _PdfViewerScreenState();
}

class _PdfViewerScreenState extends State<PdfViewerScreen> {
  // استدعاء الكنترولر تبعك
  final PdfBackendController pdfController = Get.put(PdfBackendController());

  @override
  void initState() {
    super.initState();
    // بمجرد ما تفتح الشاشة، بنبلش نحمل أو نقرأ الملف المكيّش (Cached)
    WidgetsBinding.instance.addPostFrameCallback((_) {
      pdfController.fetchPdfFromApi(widget.pdfUrl, widget.fileName);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyColor.mainColor, // استخدم ألوانك
      appBar: AppBar(
        iconTheme: IconThemeData(color: MyColor.darkMode),
        backgroundColor: MyColor.appBarColor,
        title: Text(
          "Masterclass PDF",
          style: TextStyle(color: MyColor.darkMode, fontFamily: "EB Garamond"),
        ),
      ),
      body: Obx(() {
        // 1. حالة التحميل
        if (pdfController.isLoading.value) {
          return Center(
            child: CircularProgressIndicator(color: MyColor.darkMode),
          );
        }

        // 2. حالة الفشل أو الملف غير موجود
        if (pdfController.filePath.value.isEmpty) {
          return Center(
            child: Text(
              "عذراً، فشل تحميل الملف",
              style: TextStyle(color: Colors.red, fontSize: 16),
            ),
          );
        }

        // 3. حالة النجاح: عرض الـ PDF
        return PDFView(
          filePath: pdfController.filePath.value,
          enableSwipe: true,
          swipeHorizontal: false,
          autoSpacing: false,
          pageFling: true,
          pageSnap: true,
          defaultPage: 0,
          fitPolicy: FitPolicy.BOTH,
          preventLinkNavigation: false, 
        );
      }),
    );
  }
}