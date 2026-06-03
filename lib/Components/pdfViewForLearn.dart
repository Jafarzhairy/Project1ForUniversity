// import 'package:flutter/material.dart';
// import 'package:flutter_pdfview/flutter_pdfview.dart';
// import 'package:get/get.dart';
// import 'package:ouron/Controller/PdfController.dart';

// class PdfViewPage extends StatefulWidget {
//   final String pdfUrl; // الرابط القادم من الـ Backend
//   PdfViewPage({required this.pdfUrl});

//   @override
//   _PdfViewPageState createState() => _PdfViewPageState();
// }

// class _PdfViewPageState extends State<PdfViewPage> {
//   final PdfBackendController controller = Get.put(PdfBackendController());

//   @override
//   void initState() {
//     super.initState();
//     // جلب الملف فور دخول الشاشة
//     controller.fetchPdfFromApi(widget.pdfUrl, "my_document");
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(
//         0xFF1E1C1A,
//       ), // نفس لون خلفية image_93fd77.png
//       appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0),
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 20),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const Text(
//               "NOTATION",
//               style: TextStyle(
//                 color: Color(0xFFD4AF37),
//                 fontWeight: FontWeight.bold,
//                 letterSpacing: 1.2,
//               ),
//             ),
//             const SizedBox(height: 8),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 const Expanded(
//                   child: Text(
//                     "Musical Score (Main Theme)",
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 24,
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                 ),
//                 // أيقونات التحميل والطباعة كما في الصورة
//                 Row(
//                   children: [
//                     _buildActionButton(Icons.file_download_outlined),
//                     const SizedBox(width: 8),
//                     _buildActionButton(Icons.print_outlined),
//                   ],
//                 ),
//               ],
//             ),
//             const SizedBox(height: 25),

//             // منطقة عرض الـ PDF
//             Expanded(
//               child: Obx(() {
//                 if (controller.isLoading.value) {
//                   return const Center(
//                     child: CircularProgressIndicator(color: Colors.white),
//                   );
//                 }
//                 if (controller.filePath.isEmpty) {
//                   return const Center(
//                     child: Text(
//                       "جاري تجهيز الملف...",
//                       style: TextStyle(color: Colors.white),
//                     ),
//                   );
//                 }

//                 return ClipRRect(
//                   borderRadius: BorderRadius.circular(
//                     24,
//                   ), // حواف دائرية كبيرة كما في image_93fd77.png
//                   child: PDFView(
//                     filePath: controller.filePath.value,
//                     backgroundColor: Colors.white,
//                     enableSwipe: true,
//                     autoSpacing: true,
//                     pageFling: true,
//                   ),
//                 );
//               }),
//             ),
//             const SizedBox(height: 20),
//           ],
//         ),
//       ),
//     );
//   }

//   // ويدجيت للأزرار الصغيرة الموجودة في الصورة
//   Widget _buildActionButton(IconData icon) {
//     return Container(
//       padding: const EdgeInsets.all(8),
//       decoration: BoxDecoration(
//         border: Border.all(color: Colors.white24),
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: Icon(icon, color: Colors.white70, size: 20),
//     );
//   }
// }
