import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class ControllerimagePicker extends GetxController {
  final ImagePicker _picker = ImagePicker();
  // removed redundant field; use getters below that safely return names
  // المصفوفة اللي رح تحفظ الصور (استخدمنا RxList عشان تتحدث الشاشة تلقائياً)
  RxList<File> selectedImages = <File>[].obs;
  // الصورة الأولى (موجودة إذا كان طول المصفوفة أكبر من 0)
  File? get imageName1 => selectedImages.length > 0 ? selectedImages[0] : null;

  // الصورة الثانية (موجودة فقط إذا كان طول المصفوفة أكبر من 1)
  File? get imageName2 => selectedImages.length > 1 ? selectedImages[1] : null;

  // الصورة الثالثة (موجودة فقط إذا كان طول المصفوفة أكبر من 2)
  File? get imageName3 => selectedImages.length > 2 ? selectedImages[2] : null;
  // دالة لفتح الخيارات (مفصولة تماماً عن الـ UI)
  void showImagePickerOptions() {
    // فتح القائمة من الأسفل باستخدام GetX
    Get.bottomSheet(
      Container(
        height: 220.h,
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          color: Color.fromARGB(255, 50, 45, 45),
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.camera_alt, color: Color(0xffD4AF37)),
              title: const Text(
                "Take a Photo",
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
              onTap: () {
                Get.back(); // إغلاق القائمة
                _pickFromCamera();
              },
            ),
            const Divider(color: Colors.white24),
            ListTile(
              leading: const Icon(
                Icons.photo_library,
                color: Color(0xffD4AF37),
              ),
              title: const Text(
                "Choose from Gallery",
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
              onTap: () {
                Get.back(); // إغلاق القائمة
                _pickFromGallery();
              },
            ),
          ],
        ),
      ),
    );
  }

  // التقاط من الكاميرا
  Future<void> _pickFromCamera() async {
    final XFile? photo = await _picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 50, // ضغط الصورة
    );
    if (photo != null) {
      selectedImages.add(File(photo.path));
    }
  }

  // اختيار من المعرض
  Future<void> _pickFromGallery() async {
    int remainingSlots = 3 - selectedImages.length;
    final List<XFile> galleryImages = await _picker.pickMultiImage(
      imageQuality: 50,
      limit: remainingSlots,
    );

    if (galleryImages.isNotEmpty) {
      for (var img in galleryImages.take(remainingSlots)) {
        selectedImages.add(File(img.path));
      }
    }
  }

  // ميزة إضافية: دالة لحذف صورة إذا المستخدم اختارها بالغلط
  void removeImage(int index) {
    selectedImages.removeAt(index);
  }
  // ==========================================
  // دوال وإعدادات الفيديو (إضافة جديدة)
  // ==========================================

  // المتغير الخاص بحفظ الفيديو (استخدمنا Rx لحالة القيمة الفارغة null)
  Rx<File?> selectedVideo = Rx<File?>(null);

  Object? get image1 => null;

  // التقاط فيديو من الكاميرا
  Future<void> pickVideoFromCamera() async {
    final XFile? video = await _picker.pickVideo(
      source: ImageSource.camera,
      maxDuration: const Duration(
        seconds: 30,
      ), // اختياري: تحديد أقصى مدة للتسجيل
    );
    if (video != null) {
      selectedVideo.value = File(video.path);
    }
  }

  // اختيار فيديو من المعرض (الاستديو)
  Future<void> pickVideoFromGallery() async {
    final XFile? video = await _picker.pickVideo(
      source: ImageSource.gallery,
      maxDuration: const Duration(
        seconds: 30,
      ), // تحديد المدة الأقصى بـ 30 ثانية
    );

    if (video != null) {
      selectedVideo.value = File(video.path);
    }
  }

  // ميزة إضافية: دالة لحذف الفيديو إذا المستخدم اختاره بالغلط
  void removeVideo() {
    selectedVideo.value = null;
  }

  // دالة لفتح خيارات رفع الفيديو
  void showVideoPickerOptions() {
    Get.bottomSheet(
      Container(
        height: 220.h,
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          color: Color.fromARGB(255, 50, 45, 45),
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.videocam, color: Color(0xffD4AF37)),
              title: const Text(
                "Record a Video",
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
              onTap: () {
                Get.back(); // إغلاق القائمة
                pickVideoFromCamera();
              },
            ),
            const Divider(color: Colors.white24),
            ListTile(
              leading: const Icon(
                Icons.video_library,
                color: Color(0xffD4AF37),
              ),
              title: const Text(
                "Choose from Gallery",
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
              onTap: () {
                Get.back(); // إغلاق القائمة
                pickVideoFromGallery();
              },
            ),
          ],
        ),
      ),
    );
  }
  // ==========================================
  // دالة لتفريغ الصور والفيديو بعد التنفيذ بنجاح
  // ==========================================
  void clearMedia() {
    selectedImages.clear(); // بتمسح كل الصور من المصفوفة
    selectedVideo.value = null; // بترجع قيمة الفيديو لفارغ
  }
}
