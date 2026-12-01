import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Components/MyText.dart';
import 'package:ouron/Controller/ControllerimagePicker.dart';
import 'package:ouron/Controller/SettingController/settingController.dart'; // 👈 استدعاء مسار الكنترولر

// 🌟 حولناها لـ StatelessWidget لأن GetX (عبر Obx) عم يقوم بالواجب
class AddImages extends StatelessWidget {
  const AddImages({super.key});

  @override
  Widget build(BuildContext context) {
    // 🌟 استدعاء الكنترولر الخاص بالصور
    final ControllerimagePicker imageController = Get.find<ControllerimagePicker>();

    return GetBuilder<SettingsController1>(builder: (controller) => 
     Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MyText(
            yourtext: "Instrument's Photos (Up to 3)".tr, // 💡 تصليح الإملاء
            fontFamily: "Manrope",
            fontStyle: FontStyle.normal,
            textColor: MyColor.colorForTextListAddNewInstrumentInSell,
            fontSize: 15.sp,
            fontWeight: FontWeight.w800, // خليتها 800 لتتناسق مع باقي العناوين (اختياري)
          ),
          SizedBox(height: 15.h),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. زر إضافة الصور
              InkWell(
                onTap: () {
                  imageController.showImagePickerOptions();
                },
                child: DottedBorder(
                  options: RoundedRectDottedBorderOptions(
                    color: const Color(0xffD4AF37),
                    strokeWidth: 2.0,
                    dashPattern: const [8.0, 4.0],
                    radius: Radius.circular(12.r),
                  ),
                  child: SizedBox(
                    height: 160.h,
                    width: 275.w,
                    child: const Center(
                      child: Icon(Icons.add_a_photo, color: Color(0xffD4AF37)),
                    ),
                  ),
                ),
              ),
      
              SizedBox(height: 16.h),
      
              // 2. عرض الصور المختارة وتحديثها تلقائياً
              Obx(() {
                if (imageController.selectedImages.isEmpty) {
                  return const SizedBox.shrink();
                }
      
                return Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: List.generate(
                    imageController.selectedImages.length,
                    (index) {
                      return Stack(
                        children: [
                          // الصورة
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.file(
                              imageController.selectedImages[index],
                              height: 80,
                              width: 80,
                              fit: BoxFit.cover,
                            ),
                          ),
                          // زر الحذف الصغير فوق الصورة
                          Positioned(
                            top: -5,
                            right: -5,
                            child: IconButton(
                              icon: const Icon(Icons.cancel, color: Colors.red),
                              onPressed: () {
                                imageController.removeImage(index);
                              },
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                );
              }),
            ],
          ),
        ],
      ),
    );
  }
}