import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/state_manager.dart';
import 'package:get/utils.dart';
import 'package:ouron/Components/BadyDrawer.dart';
import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Components/MyText.dart';
import 'package:ouron/Components/textFormField.dart';
import 'package:ouron/Controller/ControllerAPI.dart';
import 'package:ouron/Controller/SettingController/settingController.dart';
import 'package:ouron/view/Shared_Pref.dart';

class MyDrawer extends StatefulWidget {
  const MyDrawer({super.key});

  @override
  State<MyDrawer> createState() => _MyDrawerState();
}

class _MyDrawerState extends State<MyDrawer> {
  bool isArabic = true;
  bool isDarkMode = true;
  ControllerAPI controllerAPI = Get.find<ControllerAPI>();
  TextEditingController money = TextEditingController();
  GlobalKey<FormState> moneyKey = GlobalKey();
  TextEditingController code = TextEditingController();
  GlobalKey<FormState> codeKey = GlobalKey();
  @override
  Widget build(BuildContext context) {
    return GetBuilder<SettingsController1>(
      builder: (controller) => GetBuilder<SettingsController1>(
        builder: (controller1) => Drawer(
          width: 320.w,
          backgroundColor: MyColor.drawerColor,
          child: Container(
            margin: EdgeInsets.only(left: 32.w, right: 32.w),
            child: GetBuilder<ControllerAPI>(
              builder: (controller) => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,

                        children: [
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.all(
                                Radius.circular(64.r),
                              ),
                              border: Border.all(
                                color: Color(0xffD4AF37),
                                width: 2.w,
                              ),
                            ),
                            height: 64.h,
                            width: 59.w,
                            margin: EdgeInsets.only(top: 40.h),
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
                          Container(
                            margin: EdgeInsets.only(top: 10.h),
                            child: Text(
                              "your balanced ${controller.balanced}\$",
                              style: TextStyle(
                                color: MyColor.darkMode,
                                fontSize: 16.sp,
                              ),
                            ),
                          ),
                        ],
                      ),
                      Positioned(
                        top: 75,
                        left: (Shared_Pred.getStringData(key: "lanapp") == "en")
                            ? 35
                            : null,

                        right:
                            (Shared_Pred.getStringData(key: "lanapp") == "en")
                            ? null
                            : 35.w,
                        child: Container(
                          height: 20,
                          width: 20,
                          decoration: BoxDecoration(
                            color: Color(0xffD4AF37),
                            borderRadius: BorderRadius.all(
                              Radius.circular(20.r),
                            ),
                          ),
                          child: Container(
                            height: 20,
                            width: 20,
                            padding: EdgeInsets.all(2.r),
                            child: Icon(
                              Icons.star,
                              size: 15.r,
                              color: Color(0xffffffff),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Container(
                    margin: EdgeInsets.only(top: 25.h),
                    child: MyText(
                      yourtext: Shared_Pred.getStringData(key: 'name') ?? "",
                      fontFamily: "Manrope",
                      fontStyle: FontStyle.italic,
                      textColor: Color(0xffD4AF37),
                      fontSize: 24.sp,
                      fontWeight: FontWeight(1),
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.only(top: 10.h),
                    child: MyText(
                      yourtext: "S y m p h o n y  ",
                      fontFamily: "Manrope",
                      fontStyle: FontStyle.normal,
                      textColor: Color(0xffD4AF37).withOpacity(0.7),
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 20.h),
                  Container(margin: EdgeInsets.only(), child: BodyDrawer()),

                  SizedBox(height: 20.h),

                  GestureDetector(
                    onTap: () {
                      Get.defaultDialog(
                        title: "1Drawer".tr,
                        middleText: "",
                        textCancel: "34".tr,
                        textConfirm: "35".tr,
                        confirmTextColor: Colors.white,
                        content: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              margin: EdgeInsets.only(left: 10.h, right: 10.h),
                              child: Text(
                                "2Drawer".tr,
                                style: TextStyle(
                                  color: MyColor.colorForTextInSell,
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
                            SizedBox(height: 10.h),
                            textFormField(
                              keyBoardType: TextInputType.number,
                              hint: "5Drawer".tr,
                              controller: code,
                              key1: codeKey,
                              fontSize: 16.sp,
                              height: 60.h,
                              width: 250,
                              color: MyColor.colorForTextInSell,
                            ),
                            Container(
                              margin: EdgeInsets.only(left: 10.h, right: 10.h),
                              child: Text(
                                "3Drawer".tr,
                                style: TextStyle(
                                  color: MyColor.colorForTextInSell,
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
                            SizedBox(height: 10.h),
                            textFormField(
                              keyBoardType: TextInputType.number,
                              hint: "4Drawer".tr,
                              controller: money,
                              key1: moneyKey,
                              fontSize: 16.sp,
                              height: 60.h,
                              width: 250,
                              color: MyColor.colorForTextInSell,
                            ),
                          ],
                        ),
                        onConfirm: () async {
                          Get.back(); // Close the dialog first
                          if (money.text.isNotEmpty && code.text.isNotEmpty) {
                            await controllerAPI.chargeAccount(
                              double.parse(money.text),
                            );
                            money.clear();
                            code.clear();
                            // Close the dialog after successful operation
                          } else {
                            Get.snackbar(
                              "Error",
                              "Please enter a valid code and amount.",
                              backgroundColor: Colors.red,
                              colorText: Colors.white,
                            );
                          }
                        },
                        // onCancel: () async {
                        //   Get.back();
                        // },
                      );
                    },
                    child: ListTile(
                      // 🌟 1. إزالة الحواف (Padding) الافتراضية من اليمين واليسار بالكامل
                      contentPadding: EdgeInsets.zero,

                      // 🌟 2. إزالة المسافة الافتراضية الكبيرة بين الأيقونة والنص
                      minLeadingWidth: 0,

                      // 🌟 3. إزالة المسافة العمودية (الفراغ من فوق وتحت)
                      minVerticalPadding: 0,

                      // 🌟 4. ضغط حجم الـ ListTile ليصير بأصغر ارتفاع ممكن
                      dense: true,
                      visualDensity: const VisualDensity(
                        horizontal: 0,
                        vertical: -4,
                      ),
                      leading: Icon(
                        Icons.monetization_on_outlined,
                        color: Color(0xffA8A29E),
                      ),
                      title: Text(
                        "1Drawer".tr,
                        style: TextStyle(
                          color: Color(0xffA8A29E),
                          fontSize: 16.sp,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 20.h),
                  GestureDetector(
                    onTap: () {
                      Get.defaultDialog(
                        title: "Log Out".tr,
                        middleText: "6Drawer".tr,
                        textCancel: "No".tr,
                        textConfirm: "Yes".tr,
                        confirmTextColor: Colors.white,
                        onConfirm: () async {
                          Get.back();
                          await controllerAPI.Log_Out(); //
                          Get.offNamed("/Login");
                        },
                        onCancel: () => Get.back(),
                      );
                    },
                    child: ListTile(
                      // 🌟 1. إزالة الحواف (Padding) الافتراضية من اليمين واليسار بالكامل
                      contentPadding: EdgeInsets.zero,

                      // 🌟 2. إزالة المسافة الافتراضية الكبيرة بين الأيقونة والنص
                      minLeadingWidth: 0,

                      // 🌟 3. إزالة المسافة العمودية (الفراغ من فوق وتحت)
                      minVerticalPadding: 0,

                      // 🌟 4. ضغط حجم الـ ListTile ليصير بأصغر ارتفاع ممكن
                      dense: true,
                      visualDensity: const VisualDensity(
                        horizontal: 0,
                        vertical: -4,
                      ),
                      leading: Icon(
                        Icons.login_outlined,
                        color: Color(0xffA8A29E),
                      ),
                      title: Text(
                        "Log Out".tr,
                        style: TextStyle(
                          color: Color(0xffA8A29E),
                          fontSize: 16.sp,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
