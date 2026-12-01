import 'dart:io';
import 'dart:ui';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Components/MyText.dart';
import 'package:ouron/Controller/ControllerimagePicker.dart';
import 'package:ouron/Controller/SettingController/settingController.dart';
import 'package:ouron/Components/Verify/OtpForVerify.dart';
import 'package:ouron/Components/button_helper.dart';
import 'package:ouron/Components/textFormField.dart';
import 'package:ouron/Controller/ControllerAPI.dart';
import 'package:ouron/Controller/LocalTranslation.dart';
import 'package:ouron/Controller/SettingsController.dart';
import 'package:ouron/view/Shared_Pref.dart';

GetxController settingsController = Get.put(SettingsController());
final ControllerimagePicker imageController = Get.find<ControllerimagePicker>();

class Settings extends StatefulWidget {
  // 🌟 حذفت متحولات الثيم من هون (them و newThem)
  Settings({super.key});
  State<Settings> createState() => _Settings();
}

class _Settings extends State<Settings> {
  ControllerAPI controllerAPI = Get.find<ControllerAPI>();
  String language = "en";
  bool newLan = true;

  @override
  Widget build(BuildContext context) {
    File? idCardImage;
    File? personalImage;

    final ImagePicker _picker = ImagePicker();

    // دالة لاختيار الصورة
    Future<void> _pickImage(bool isIdCard) async {
      final XFile? pickedFile = await _picker.pickImage(
        source: ImageSource.gallery,
      );
      if (pickedFile != null) {
        setState(() {
          if (isIdCard) {
            idCardImage = File(pickedFile.path);
          } else {
            personalImage = File(pickedFile.path);
          }
        });
      }
    }

    // ودجت صغيرة لبناء مربع الرفع بتنسيقك
    Widget _buildImagePickerBox({
      required String title,
      required File? imageFile,
      required VoidCallback onTap,
      required VoidCallback onRemove,
    }) {
      return GetBuilder<SettingsController1>(
        builder: (controller) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MyText(
              yourtext: title,
              fontFamily: "Manrope",
              fontStyle: FontStyle.normal,
              textColor: MyColor.colorForTextInSell,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
            SizedBox(height: 10),
            if (imageFile == null)
              InkWell(
                onTap: onTap,
                child: DottedBorder(
                  options: RoundedRectDottedBorderOptions(
                    color: const Color(0xffD4AF37),
                    strokeWidth: 2.0,
                    dashPattern: const [8.0, 4.0],
                    radius: Radius.circular(12),
                  ),
                  child: SizedBox(
                    height: 90,
                    width: double.infinity,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.cloud_upload_outlined,
                          color: Color(0xffD4AF37),
                          size: 40,
                        ),
                        SizedBox(height: 8),
                        Text(
                          "1".tr,
                          style: TextStyle(
                            color: MyColor.colorForTextInSell,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              )
            else
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.file(
                      imageFile,
                      height: 90,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    top: 5,
                    right: 5,
                    child: CircleAvatar(
                      backgroundColor: Colors.white,
                      radius: 15,
                      child: IconButton(
                        padding: EdgeInsets.zero,
                        icon: Icon(Icons.close, color: Colors.red, size: 20),
                        onPressed: onRemove,
                      ),
                    ),
                  ),
                ],
              ),
          ],
        ),
      );
    }

    String? email = Shared_Pred.getStringData(key: 'email');
    String? name = Shared_Pred.getStringData(key: 'name');
    Localtranslation localtranslation = Get.find<Localtranslation>();
    ControllerAPI controllerAPI = Get.find<ControllerAPI>();
    // 🌟 غلفنا الشاشة كلها هون لحتى الـ AppBar والخلفية يتحدثوا مع بعض
    return GetBuilder<SettingsController1>(
      init: SettingsController1(),
      builder: (themeController) {
        return Scaffold(
          appBar: AppBar(
            iconTheme: IconThemeData(color: MyColor.darkMode, size: 25.sp),
            shadowColor: MyColor.darkMode,
            backgroundColor: MyColor.mainColor, // 🌟 صار يتأثر فوراً
            title: MyText(
              yourtext: "Synphony",
              fontFamily: "EBGaramond",
              fontStyle: FontStyle.italic,
              textColor: MyColor.darkMode,
              fontSize: 24.sp,
              fontWeight: FontWeight.normal,
            ),
          ),
          body: Container(
            color: MyColor.homePagebackground,
            child: Container(
              margin: EdgeInsets.only(top: 24.h, left: 24.w, right: 24.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Container(
                    padding: EdgeInsets.only(top: 24.h),
                    width: 342.w,
                    height: 130.h,
                    decoration: BoxDecoration(
                      color: MyColor.CardColor,
                      borderRadius: BorderRadius.all(Radius.circular(12.r)),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 24.w,
                      children: [
                        Container(
                          margin: EdgeInsets.only(
                            left: 24.w,
                            top: 5.h,
                            right: 24.w,
                          ),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: MyColor.ThirdTextColor,
                          ),
                          height: 64.h,
                          width: 59.w,
                          // 🌟 التعديل هنا: سألناه أولاً إذا المصفوفة مو فاضية
                          child:
                              (controllerAPI.infoSeller1.isNotEmpty &&
                                  controllerAPI.infoSeller1[0]['image'] !=
                                      null &&
                                  controllerAPI.infoSeller1[0]['image']
                                      .toString()
                                      .isNotEmpty)
                              ? ClipRRect(
                                  borderRadius: BorderRadius.circular(40.r),
                                  child: Image.network(
                                    controllerAPI.infoSeller1[0]['image'],
                                    fit: BoxFit.cover,
                                  ),
                                )
                              : ClipRRect(
                                  borderRadius: BorderRadius.circular(40.r),
                                  child: Image.asset(
                                    'images/images123.png',
                                    fit: BoxFit.cover,
                                  ),
                                ),
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              MyText(
                                yourtext: name ?? "",
                                fontFamily: "EBGaramond",
                                fontStyle: FontStyle.normal,
                                textColor: MyColor.ThirdTextColor,
                                fontSize: 30.sp,
                                fontWeight: FontWeight.normal,
                              ),
                              Expanded(
                                child: MyText(
                                  yourtext: email ?? "",
                                  fontFamily: "Manrope",
                                  fontStyle: FontStyle.normal,
                                  textColor: MyColor.secondTextColor,
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.normal,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 48.h),
                  MyText(
                    yourtext: '1Settings'.tr,
                    fontFamily: 'EBGaramond',
                    fontStyle: FontStyle.normal,
                    textColor: MyColor.darkMode,
                    fontSize: 20.sp,
                    fontWeight: FontWeight.normal,
                  ),
                  SizedBox(height: 16.h),
                  SettingButtonHelper(
                    ontap: () {
                      showDialog(
                        context: context,
                        builder: (context) => GetBuilder<SettingsController>(
                          init: SettingsController(),
                          builder: (controller) => Center(
                            child: Material(
                              type: MaterialType.transparency,
                              child: Container(
                                width: 340.w,
                                height: 400.h,
                                decoration: BoxDecoration(
                                  color: MyColor.CardColor,

                                  borderRadius: BorderRadius.all(
                                    Radius.circular(12.r),
                                  ),
                                ),
                                child: Container(
                                  margin: EdgeInsets.all(24.r),
                                  height: 400.h,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      MyText(
                                        yourtext: 'Enter your current password',
                                        fontFamily: 'EBGaramond',
                                        fontStyle: FontStyle.normal,
                                        textColor: MyColor.darkMode,
                                        fontSize: 20.sp,
                                        fontWeight: FontWeight.normal,
                                      ),
                                      SizedBox(height: 16.h),
                                      textFormField(
                                        hint: 'current password',
                                        key1: controller.currentPasswordKey,
                                        fontSize: 12.sp,
                                        height: 64.h,
                                        width: 300.w,
                                        color: MyColor.secondTextColor,
                                        controller: controller
                                            .currentPasswordController,
                                      ),
                                      SizedBox(height: 24.h),
                                      MyText(
                                        yourtext: 'Enter your new password',
                                        fontFamily: 'EBGaramond',
                                        fontStyle: FontStyle.normal,
                                        textColor: MyColor.darkMode,
                                        fontSize: 20.sp,
                                        fontWeight: FontWeight.normal,
                                      ),
                                      SizedBox(height: 16.h),
                                      textFormField(
                                        hint: 'new password',
                                        key1: controller.newPasswordKey,
                                        fontSize: 12.sp,
                                        height: 64.h,
                                        width: 300.w,
                                        color: MyColor.secondTextColor,
                                        controller:
                                            controller.newPasswordController,
                                      ),
                                      SizedBox(height: 30.h),
                                      buttonHelper(
                                        high: 60.h,
                                        width: 300.w,
                                        color: MyColor.darkMode,
                                        text: "Confirm",
                                        textsize: 16.sp,
                                        BorderColor: MyColor.darkMode,
                                        textcolor: Colors.white,
                                        onPressed: () async {
                                          if (controller
                                                      .currentPasswordController
                                                      .text ==
                                                  "" ||
                                              controller
                                                      .newPasswordController
                                                      .text ==
                                                  "") {
                                            Get.snackbar(
                                              "Error",
                                              "Please fill all fields",
                                              backgroundColor: Colors.red,
                                              colorText: Colors.white,
                                            );
                                            return;
                                          }
                                          await controllerAPI.changePassword(
                                            controller
                                                .currentPasswordController
                                                .text,
                                            controller
                                                .newPasswordController
                                                .text,
                                          );
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                    icon: Icon(
                      Icons.lock_clock_outlined,
                      color: MyColor.darkMode,
                      size: 20.sp,
                    ),
                    text: "2Settings".tr,
                    tile: "",
                  ),
                  SizedBox(height: 8.h),
                  SettingButtonHelper(
                    ontap: () async {
                      Get.toNamed("/Verify");
                    },
                    icon: Icon(
                      Icons.safety_check_outlined,
                      color: MyColor.darkMode,
                      size: 20.sp,
                    ),
                    text: "4Settings".tr,
                    tile: "",
                  ),
                  SizedBox(height: 32.h),
                  MyText(
                    yourtext: '5Settings'.tr,
                    fontFamily: 'EBGaramond',
                    fontStyle: FontStyle.normal,
                    textColor: MyColor.darkMode,
                    fontSize: 20.sp,
                    fontWeight: FontWeight.normal,
                  ),
                  SizedBox(height: 16.h),

                  SettingButtonHelper(
                    ontap: () {
                      if (newLan == true) {
                        newLan = false;
                        localtranslation.changeLanguages("ar");
                        Shared_Pred.setStringData(key: "lanapp", value: "ar");
                      } else {
                        newLan = true;
                        localtranslation.changeLanguages("en");
                        Shared_Pred.setStringData(key: "lanapp", value: "en");
                      }
                    },
                    icon: Icon(
                      Icons.language_outlined,
                      color: MyColor.darkMode,
                      size: 20.sp,
                    ),
                    text: "6Settings".tr,
                    tile: (Shared_Pred.getStringData(key: "lanapp") == "en")
                        ? "English"
                        : "عربي",
                  ),
                  SizedBox(height: 8.h),

                  // 🌟 شلنا الـ GetBuilder من هون لأنو الشاشة كلها صارت مغلفة، وخليناه يقرا من الكونترولر الأساسي
                  SettingButtonHelper(
                    ontap: () {
                      themeController.toggleTheme();
                    },
                    icon: Icon(
                      Icons.dark_mode_outlined,
                      color: MyColor.darkMode,
                      size: 20.sp,
                    ),
                    text: "7Settings".tr,
                    tile: (themeController.them == "Dark") ? "Dark" : "Light",
                  ),
                  SizedBox(height: 32.h),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class SettingButtonHelper extends StatelessWidget {
  final Icon icon;
  final String text;
  final String tile;
  final VoidCallback ontap;
  const SettingButtonHelper({
    super.key,
    required this.icon,
    required this.text,
    required this.tile,
    required this.ontap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: ontap,
      child: Container(
        width: double.infinity,
        height: 60.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(12.r)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              spacing: 24.w,
              children: [
                Container(child: icon),

                MyText(
                  yourtext: text,
                  fontFamily: "Manrope",
                  fontStyle: FontStyle.normal,
                  textColor: MyColor.ThirdTextColor,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.normal,
                ),
              ],
            ),
            MyText(
              yourtext: tile,
              fontFamily: "Manrope",
              fontStyle: FontStyle.normal,
              textColor: MyColor.secondTextColor,
              fontSize: 14.sp,
              fontWeight: FontWeight.normal,
            ),
          ],
        ),
      ),
    );
  }
}
