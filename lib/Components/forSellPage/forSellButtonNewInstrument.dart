import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Components/button_helper.dart';
import 'package:ouron/Controller/SellController.dart';


class Forsellbuttonnewinstrument extends StatefulWidget {
  const Forsellbuttonnewinstrument({super.key});

  @override
  State<Forsellbuttonnewinstrument> createState() =>
      _ForsellbuttonnewinstrumentState();
}

class _ForsellbuttonnewinstrumentState
    extends State<Forsellbuttonnewinstrument> {
  @override
  Widget build(BuildContext context) {
    SellController controller = Get.find<SellController>();
    return InkWell(
      onTap: () {
        if (controller.scrollKey.currentContext != null) {
          Scrollable.ensureVisible(
            controller.scrollKey.currentContext!,
            duration: Duration(milliseconds: 800), // سرعة النزول
            curve: Curves.easeInOut,
          );
        }
      },
      child: buttonHelper(
        high: 56.h,
        width: 340.w,
        color: Color(0xffD4AF37),
        text: "Add New Instrument".tr,
        textsize: 16.sp,
        BorderColor: Color(0xffD4AF37),
        textcolor: MyColor.colorForTextInSell,
      ),
    );
  }
}
