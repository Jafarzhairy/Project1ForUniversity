import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:ouron/Components/button_helper.dart';
import 'package:ouron/Components/forSellPage/Dialog.dart'; // تأكد من مسار الديالوج
import 'package:ouron/Controller/SellController.dart';
import 'package:ouron/Controller/ControllerAPI.dart';
import 'package:ouron/Controller/ControllerimagePicker.dart';
import 'package:ouron/Controller/AudioController.dart';
import 'package:ouron/Controller/VideoController.dart';

// 🌟 حولناها لـ StatelessWidget لأداء خيالي
class ShowDialog extends StatelessWidget {
  const ShowDialog({super.key});

  @override
  Widget build(BuildContext context) {
    // 🌟 استدعاء كل الكونترولرات اللي بنحتاجها لحظة الرفع
    final SellController sellCtrl = Get.find<SellController>();
    final ControllerimagePicker imageController = Get.find<ControllerimagePicker>();
    // final AudioController audioController = Get.find<AudioController>();
    final VideoController videoCtrl = Get.find<VideoController>();
    final ControllerAPI controllerAPI = Get.find<ControllerAPI>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InkWell(
          onTap: () {
            // استدعاء ديالوج الأسئلة بكل نظافة
            ConfirmUploadDialog.show(
              onConfirm: (selectedAnnouncement, selectedRepricing) {
                // 1. التحقق من كل الشروط قبل الإرسال (عبر الكنترولر)
                bool isFormValid = true;
                String errorMsg = "";

                if (sellCtrl.titleController.text.isEmpty) {
                  isFormValid = false;
                  errorMsg = "Please select an Instrument Type";
                } else if (sellCtrl.descController.text.isEmpty) {
                  isFormValid = false;
                  errorMsg = "Please enter a Description";
                } else if (sellCtrl.myState == 0) {
                  isFormValid = false;
                  errorMsg = "Please choose whether it's for Renting or Selling";
                } else if (sellCtrl.myState == 1 && sellCtrl.rentController.text.isEmpty) {
                  isFormValid = false;
                  errorMsg = "Please enter the Rent price";
                } else if (sellCtrl.myState == 2 && sellCtrl.sellController.text.isEmpty) {
                  isFormValid = false;
                  errorMsg = "Please enter the Selling price";
                } else if (sellCtrl.stateInstrument == 0) {
                  isFormValid = false;
                  errorMsg = "Please select the State of the Instrument (New/Used)";
                } else if (sellCtrl.numController.text.isEmpty) {
                  isFormValid = false;
                  errorMsg = "Please enter the number of instruments";
                } else if (imageController.selectedImages.isEmpty) {
                  isFormValid = false;
                  errorMsg = "Please add at least 1 photo for the instrument";
                } else if (selectedAnnouncement == -1 || selectedRepricing == -1) {
                  isFormValid = false;
                  errorMsg = "Please answer the questions before confirming";
                }

                // 2. التنفيذ
                if (isFormValid) {
                  // إغلاق الديالوج
                  Get.back();

                  // استدعاء الـ API ونمررله كل المتغيرات من الكونترولرات
                  controllerAPI.addInstrument(
                    title: sellCtrl.titleController.text,
                    description: sellCtrl.descController.text,
                    image1: imageController.imageName1,
                    image2: imageController.imageName2,
                    image3: imageController.imageName3,
                    // audio: audioController.selectedAudioFile,
                    video: videoCtrl.video,
                    is_for_sale: sellCtrl.instrumentType2,
                    is_for_rent: sellCtrl.instrumentType1,
                    count: int.parse(sellCtrl.numController.text),
                    condition: sellCtrl.instrumentCondition,
                    sale_price: double.tryParse(sellCtrl.sellController.text) ?? 0.0,
                    rent_price_daily: double.tryParse(sellCtrl.rentController.text) ?? 0.0,
                    announcement: selectedAnnouncement,
                    repricing: selectedRepricing,governorate: sellCtrl.govController.text,
  office: sellCtrl.officeController.text,
                  );
                } else {
                  // إغلاق الديالوج مشان يطلع السناك بار وراها مباشرة
                  Get.back();

                  // إظهار رسالة الخطأ
                  Get.snackbar(
                    "Missing Information",
                    errorMsg,
                    backgroundColor: Colors.redAccent,
                    colorText: Colors.white,
                    snackPosition: SnackPosition.TOP,
                    duration: const Duration(seconds: 3),
                    icon: const Icon(Icons.warning, color: Colors.white),
                  );
                }
              },
            );
          },
          child: buttonHelper(
            high: 50.h,
            width: 280.w,
            color: const Color(0xffD4AF37),
            text: "Upload Instrument".tr,
            textsize: 16.sp,
            BorderColor: const Color(0xffD4AF37),
            textcolor: Colors.white,
          ),
        ),
      ],
    );
  }
}