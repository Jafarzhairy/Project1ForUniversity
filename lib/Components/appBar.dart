import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Components/MyText.dart';
import 'package:ouron/Controller/ControllerNotefecation.dart';
import 'package:ouron/Controller/SettingController/settingController.dart';
import 'package:ouron/view/Cart.dart';
import 'package:ouron/view/Notefecation.dart';

class MyAppBar extends StatelessWidget implements PreferredSizeWidget {
  MyAppBar({super.key});

  // 🌟 1. طلعنا الكونترولر برات الـ build، والأهم ضفنا permanent: true 
  // لحتى يضل شغال بالخلفية وما ينحذف أبداً ويبقى الويب سوكيت متصل
  final NotificationController notifController = Get.put(NotificationController(), permanent: true);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SettingsController1>(
      init: SettingsController1(),
      builder: (controller) => AppBar(
        backgroundColor: MyColor.appBarColor,
        iconTheme: IconThemeData(color: MyColor.darkMode),
        elevation: 0,
        shape: Border(
          bottom: BorderSide(color: MyColor.bottomBorderForAppBar, width: 1.w),
        ),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: MyColor.bottomBorderForAppBar.withAlpha(180),
                width: 1.w,
              ),
            ),
          ),
        ),

        title: MyText(
          yourtext: "Symphony",
          fontFamily: "EBGaramond",
          fontStyle: FontStyle.italic,
          textColor: MyColor.darkMode,
          fontSize: 30.sp,
          fontWeight: FontWeight.w100,
        ),
        centerTitle: false,

        actions: [
          IconButton(
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
            onPressed: () {
              notifController.makeItRead();
              Get.to(() => Notefecation()); 
            },
            icon: Obx(
              () => Badge(
                isLabelVisible: notifController.unreadCount.value > 0,
                label: Text(
                  '${notifController.unreadCount.value}',
                  style: TextStyle(color: Colors.white, fontSize: 10.sp),
                ),
                backgroundColor: Colors.red,
                child: Icon(
                  Icons.notifications_outlined,
                  size: 30.r,
                  color: MyColor.darkMode,
                ),
              ),
            ),
          ),
          IconButton(
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
            onPressed: () {
              Get.to(() => Cart());
            },
            icon: const Icon(Icons.shopping_cart, color: Color(0xffD4AF37)),
          ),
          SizedBox(width: 16.w),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(60.h);
}