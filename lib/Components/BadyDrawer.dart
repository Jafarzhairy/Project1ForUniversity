import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ouron/Controller/SettingController/settingController.dart';
import 'package:url_launcher/url_launcher.dart'; // 🌟 أضفنا مكتبة الروابط

// import 'package:get/get_core/src/get_main.dart';

class BodyDrawer extends StatefulWidget {
  const BodyDrawer({super.key});

  @override
  State<BodyDrawer> createState() => _BodyDrawerState();
}

List items_Drawer = [
  {"icon": Icons.verified, "text": "Account verification", "page": "/Verify"},
  {"icon": Icons.music_note, "text": "My Orders", "page": "/MyOrders"},
  {"icon": Icons.class_, "text": "Masterclasses", "page": "/Learn"},

  // {
  //   "icon": Icons.queue_music_outlined,
  //   "text": "My Collection",
  //   "page": "/MyCollection",
  // },
  {"icon": Icons.settings, "text": "Settings", "page": "/Settings"},
  {"icon": Icons.quiz_outlined, "text": "Help & Support", "page": "/WhatsApp"},
];

class _BodyDrawerState extends State<BodyDrawer> {
  // 🌟 دالة فتح الواتساب
  Future<void> openWhatsApp() async {
    String phoneNumber = "963983061603"; // حط الرقم هون
    String message = "مرحباً، أحتاج إلى مساعدة في تطبيق Ouron";

    final Uri whatsappUrl = Uri.parse(
      "https://wa.me/$phoneNumber?text=${Uri.encodeComponent(message)}",
    );

    try {
      if (await canLaunchUrl(whatsappUrl)) {
        await launchUrl(whatsappUrl, mode: LaunchMode.externalApplication);
      } else {
        Get.snackbar("تنبيه", "تطبيق واتساب غير مثبت على جهازك");
      }
    } catch (e) {
      Get.snackbar("خطأ", "حدث خطأ أثناء محاولة فتح الواتساب");
    }
  }

  @override
  Widget build(BuildContext context) {
    return  GetBuilder<SettingsController1>(builder: (controller) => 
    Container(
        // alignment: Alignment.topLeft,
        width: 271.w,
        // height: 400.h,
        child: ListView.builder(
          itemCount: items_Drawer.length,
          padding: EdgeInsets.zero,
          itemBuilder: (context, index) => ListTile(
            onTap: () async {
              Get.back(); // أغلق الـ Drawer أول
              await Future.delayed(Duration(milliseconds: 100));
      
              // 🌟 التعديل هون: فحص المسار لتشغيل الواتساب أو الانتقال لصفحة
              String targetPage = items_Drawer[index]["page"].toString();
      
              if (targetPage == "/WhatsApp") {
                openWhatsApp(); // تشغيل دالة الواتساب مباشرة
              } else {
                Get.toNamed(targetPage); // الانتقال الطبيعي لباقي الصفحات
              }
            },
            contentPadding: EdgeInsets.zero,
            leading: Icon(items_Drawer[index]["icon"]),
            title: Text(items_Drawer[index]["text"].toString().tr),
            iconColor: Color(0xffA8A29E),
            titleTextStyle: TextStyle(
              fontFamily: "Manrope",
              fontSize: 16.sp,
              color: Color(0xffA8A29E),
            ),
          ),
      
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
        ),
      ),
    );
  }
}
