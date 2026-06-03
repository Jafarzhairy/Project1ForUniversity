import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Components/MyText.dart';
import 'package:ouron/view/Cart.dart';

// ضفنا implements PreferredSizeWidget عشان يشتغل بسلاسة مع الـ Scaffold
class MyAppBar extends StatelessWidget implements PreferredSizeWidget {
  const MyAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: MyColor.appBarColorInDark,
      iconTheme: IconThemeData(color: MyColor.darkMode),
      elevation: 0, // إزالة الظل الافتراضي
      // 🌟 السحر هون: عملنا البوردر السفلي من خصائص الـ AppBar مباشرة
      shape: Border(
        bottom: BorderSide(
          color: MyColor.bottomBorderForAppBarInDark,
          width: 1.w,
        ),
      ),

      // 🌟 العنوان
      title: MyText(
        yourtext: "Symphony",
        fontFamily: "EBGaramond",
        fontStyle: FontStyle.italic,
        textColor: MyColor.darkMode,
        fontSize: 30.sp,
        fontWeight: FontWeight.w100,
      ),
      centerTitle:
          false, // عشان يكون العنوان عاليسار بعد زر القائمة (الـ Drawer)
      // 🌟 الأزرار اللي عاليمين (الإشعارات والصورة)
      actions: [
        IconButton(
          padding: EdgeInsets.zero,

          // 2. إزالة القيود الافتراضية للحجم (لحتى ما يجبره يكون 48x48)
          constraints: const BoxConstraints(),
          onPressed: () {},
          icon: Icon(
            Icons.notifications_outlined,
            size: 30.r,
            color: MyColor.darkMode,
          ),
        ),
        // SizedBox(width: 5.w),
        IconButton(
          padding: EdgeInsets.zero,

          // 2. إزالة القيود الافتراضية للحجم (لحتى ما يجبره يكون 48x48)
          constraints: const BoxConstraints(),
          onPressed: () {
            Get.to(Cart());
          },
          icon: Icon(Icons.shopping_cart, color: Color(0xffD4AF37)),
        ),
        SizedBox(width: 10.w), // مسافة صغيرة بين الجرس والصورة
        Container(
          width: 36.w,
          height: 38.h,
          margin: EdgeInsets.only(
            right: 20.w,
            // left: 20.w,
          ), // مسافة من حافة الشاشة اليمين
          child: ClipRRect(
            borderRadius: BorderRadius.all(Radius.circular(40.r)),
            child: Image.asset("images/unnamed (2).jpg", fit: BoxFit.cover),
          ),
        ),
      ],
    );
  }

  // تحديد الارتفاع المفضل للـ AppBar
  @override
  Size get preferredSize => Size.fromHeight(60.h);
}
