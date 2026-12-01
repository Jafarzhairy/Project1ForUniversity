import 'dart:io';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // 🌟 مكتبة التحكم بشريط النظام
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:image_picker/image_picker.dart';
import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Components/MyText.dart';
import 'package:ouron/Components/Verify/OtpForVerify.dart';
import 'package:ouron/Components/button_helper.dart';
import 'package:ouron/Controller/ControllerAPI.dart';
import 'package:ouron/Controller/SettingController/settingController.dart';

class VerifyAccount extends StatefulWidget {
  const VerifyAccount({super.key});

  @override
  State<VerifyAccount> createState() => _VerifyAccountState();
}

class _VerifyAccountState extends State<VerifyAccount> {
  // 🌟 الكود السحري لإخفاء الشريط الرمادي وإجبار الشفافية
  @override
  void initState() {
    super.initState();
    // 1. يخلي التطبيق يمتد لتحت شريط الأزرار تماماً
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);

    // 2. يجبر الشريط يكون شفاف ويلغي الحماية الرمادية تبع الأندرويد
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        systemNavigationBarColor: Colors.transparent, // شفاف ليأخذ لون الشاشة
        systemNavigationBarDividerColor: Colors.transparent, // إخفاء أي خط
        systemNavigationBarIconBrightness: Brightness.light, // أزرار بيضاء
        systemNavigationBarContrastEnforced:
            false, // 🌟 إلغاء الحماية الرمادية الإجبارية
      ),
    );
  }

  // متغيرات لحفظ الصور المختارة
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
    return Column(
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
                    const Icon(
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
                    icon: const Icon(Icons.close, color: Colors.red, size: 20),
                    onPressed: onRemove,
                  ),
                ),
              ),
            ],
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    ControllerAPI controllerAPI = Get.find<ControllerAPI>();
    return GetBuilder<SettingsController1>(builder: (controller) => 
      Scaffold(
        // 🌟 توحيد لون الخلفية للأسود الفخم
        backgroundColor: MyColor.BackGroundColorForFavprite,
      
        body: SingleChildScrollView(
          child: Container(
            margin: EdgeInsets.only(top: 30, left: 20, right: 20, bottom: 30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: MyText(
                    yourtext: "2".tr,
                    fontFamily: "Manrope",
                    fontStyle: FontStyle.normal,
                    textColor: MyColor.colorForTextInSell,
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 10),
                MyText(
                  yourtext: "3".tr,
                  fontFamily: "Manrope",
                  fontStyle: FontStyle.normal,
                  textColor: MyColor.colorForTextInSell,
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                ),
                SizedBox(height: 20),
                MyText(
                  yourtext: "4".tr,
                  fontFamily: "Manrope",
                  fontStyle: FontStyle.normal,
                  textColor: MyColor.colorForTextInSell,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
                SizedBox(height: 20),
      
                // 🌟 مربع رفع الهوية
                _buildImagePickerBox(
                  title: "5".tr,
                  imageFile: idCardImage,
                  onTap: () => _pickImage(true),
                  onRemove: () => setState(() => idCardImage = null),
                ),
      
                SizedBox(height: 20),
      
                // 🌟 مربع رفع الصورة الشخصية
                _buildImagePickerBox(
                  title: "6".tr,
                  imageFile: personalImage,
                  onTap: () => _pickImage(false),
                  onRemove: () => setState(() => personalImage = null),
                ),
                SizedBox(height: 15),
                InkWell(
                  onTap: () async {
                    if (personalImage == null || idCardImage == null) {
                      Get.snackbar(
                        "Error",
                        "Please upload both images before proceeding.",
                        backgroundColor: Colors.red[400],
                      );
                      return;
                    }
      
                    String? token =
                        (controllerAPI.token == null || controllerAPI.token == "")
                        ? controllerAPI.tokenAG
                        : controllerAPI.token;
      
                    controllerAPI.idCardImage = idCardImage;
                    controllerAPI.personalImage = personalImage;
      
                    await controllerAPI.sendTokenForVerify();
      
                    // 🌟 التعديل السحري هون: نمرر الدالة اللي بتفرغ الصور
                    OtpForVerify.show();
                  },
                  child: buttonHelper(
                    high: 50,
                    width: double.infinity,
                    color: Color(0xffD4AF37),
                    text: "7".tr,
                    textsize: 16,
                    BorderColor: Color(0xffD4AF37),
                    textcolor: Colors.white,
                  ),
                ),
                SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
