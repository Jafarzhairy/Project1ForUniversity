import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:get/state_manager.dart';
import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Controller/ControllerNotefecation.dart';
import 'package:ouron/Controller/SettingController/settingController.dart';
import 'package:ouron/Controller/ControllerAPI.dart';
import 'package:ouron/Controller/ControllerForBottomNavigatorCounter.dart';
import 'package:ouron/Controller/ShopController.dart';

class Bottomnavigatorbar extends StatefulWidget {
  const Bottomnavigatorbar({super.key});

  @override
  State<Bottomnavigatorbar> createState() => _BottomnavigatorbarState();
}

int index = 0;

class _BottomnavigatorbarState extends State<Bottomnavigatorbar> {
  ControllerForBottomNavigatorCounter controllerForBottomNavigatorCounter =
      Get.put(ControllerForBottomNavigatorCounter());
  @override
  Widget build(BuildContext context) {
    return GetBuilder<SettingsController1>(
      builder: (controller) => Container(
        // ✅ 1. السماكة المطلوبة للخط الذهبي
        padding: EdgeInsets.only(top: 2.h),

        decoration: BoxDecoration(
          // ✅ 2. السر هنا: نجعل لون الصندوق بالكامل ذهبي! (ليس داكناً)
          color: MyColor
              .darkMode, // اللون الأساسي للصندوق (يمكنك تعديله حسب التصميم)

          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30.r),
            topRight: Radius.circular(30.r),
          ),
        ),

        child: ClipRRect(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(28.r), // أصغر بدرجتين ليتناسق مع الحافة
            topRight: Radius.circular(28.r),
          ),

          child: GetBuilder<ControllerForBottomNavigatorCounter>(
            init: controllerForBottomNavigatorCounter,
            builder: (controller) => BottomNavigationBar(
              elevation: 0,
              backgroundColor:
                  MyColor.bottomNavigatorBar, // اللون الداكن للشريط هنا
              currentIndex: controller.currentIndex,
              type: BottomNavigationBarType.fixed,

              // ... باقي الكود الخاص بك (onTap، الألوان، والعناصر) ...
              onTap: (value) {
                // 1. تغيير الصفحة كالمعتاد
                controller.changePage(value);

                // 🌟 2. التحديث التلقائي: إذا كان الاندكس هو صفحة المتجر (0)
                if (value == 0) {
                  // نتأكد أن الكنترولر موجود بالذاكرة عشان ما يضرب إيرور
                  if (Get.isRegistered<ControllerAPI>()) {
                    Get.find<ControllerAPI>().infoSeller();
                  }
                  // نتأكد أن الكنترولر موجود بالذاكرة عشان ما يضرب إيرور
                  if (Get.isRegistered<ShopController>()) {
                    Get.find<ShopController>().fetchDataAndShow();
                  }
                  if (Get.isRegistered<NotificationController>()) {
                    // 🌟 تحديث العدد قبل الانتقال للشاشة
                    Get.find<NotificationController>().unreadCount.refresh();
                  }
                }
                if (value == 3) {
                  // نتأكد أن الكنترولر موجود بالذاكرة عشان ما يضرب إيرور
                  if (Get.isRegistered<ControllerAPI>()) {
                    Get.find<ControllerAPI>().infoSeller();
                  }
                }
              },

              selectedLabelStyle: TextStyle(color: Color(0xffD4AF37)),
              unselectedLabelStyle: TextStyle(color: Color(0xff9A9088)),
              selectedItemColor: Color(0xffD4AF37),
              unselectedItemColor: Color(0xff9A9088),
              items: [
                BottomNavigationBarItem(
                  icon: Icon(Icons.shop_2),
                  label: "Sell".tr,
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.library_music_sharp),
                  label: "LEARN".tr,
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.backpack_rounded),
                  label: "RENT".tr,
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.backup_table_rounded),
                  label: "Add".tr,
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.favorite),
                  label: "FAVORITE".tr,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
