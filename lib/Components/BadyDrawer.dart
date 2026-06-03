import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:ouron/view/MyOrders.dart';

class BodyDrawer extends StatefulWidget {
  const BodyDrawer({super.key});

  @override
  State<BodyDrawer> createState() => _BodyDrawerState();
}

List items_Drawer = [
  {"icon": Icons.music_note, "text": "Instruments", "page": "/MyOrders"},
  {"icon": Icons.class_, "text": "Masterclasses", "page": "/Masterclasses"},
  {
    "icon": Icons.padding_outlined,
    "text": "Sheet Music",
    "page": "/SheetMusic",
  },
  {
    "icon": Icons.queue_music_outlined,
    "text": "My Collection",
    "page": "/MyCollection",
  },
  {"icon": Icons.settings, "text": "Settings", "page": "/Settings"},
  {
    "icon": Icons.quiz_outlined,
    "text": "Help & Support",
    "page": "/HelpSupport",
  },
];

class _BodyDrawerState extends State<BodyDrawer> {
  @override
  Widget build(BuildContext context) {
    return Container(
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
            Get.toNamed(items_Drawer[index]["page"].toString());
          },
          contentPadding: EdgeInsets.zero,
          leading: Icon(items_Drawer[index]["icon"]),
          title: Text(items_Drawer[index]["text"]),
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
    );
  }
}
