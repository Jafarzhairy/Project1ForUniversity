import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Components/MyText.dart';
import 'package:ouron/view/Cart.dart';
import 'package:ouron/view/Notefecation.dart';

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
      flexibleSpace: Container(
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: MyColor.bottomBorderForAppBarInDark.withAlpha(180),
              width: 1.w,
            ),
          ),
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
        Stack(children: [IconButton( padding: EdgeInsets.zero,

          // 2. إزالة القيود الافتراضية للحجم (لحتى ما يجبره يكون 48x48)
          constraints: const BoxConstraints(),
          onPressed: () {
            Get.to(Notefecation());
          },
      icon: Badge(
                // هاي الخاصية بتخفي العداد إذا كان 0
                isLabelVisible: 2 > 0,
                // شكل الرقم جوا الدائرة الحمراء
                label: Text(
                  '${2}',
                  style: TextStyle(color: Colors.white, fontSize: 10.sp),
                ),
                backgroundColor: Colors.red, // لون العداد
                child: Icon(
                  Icons.notifications_outlined,
                  size: 30.r,
                  color: MyColor.darkMode,
                ),))],)
         ,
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
        SizedBox(width: 16.w),
      ],
    );
  }

  // تحديد الارتفاع المفضل للـ AppBar
  @override
  Size get preferredSize => Size.fromHeight(60.h);
}
