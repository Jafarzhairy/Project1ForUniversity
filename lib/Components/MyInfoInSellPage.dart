import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Components/MyText.dart';
import 'package:ouron/Controller/SettingController/settingController.dart';

class Myinfoinsellpage extends StatefulWidget {
  final Icon icon;
  final String description;
  final String number;
  final int index;
  const Myinfoinsellpage({
    super.key,
    required this.index,
    required this.icon,
    required this.description,
    required this.number,
  });

  @override
  State<Myinfoinsellpage> createState() => _MyinfoinsellpageState();
}

bool state = true;

class _MyinfoinsellpageState extends State<Myinfoinsellpage> {
  @override
  Widget build(BuildContext context) {
    return GetBuilder<SettingsController1>(
      builder: (controller) => InkWell(
        onTap: () {},
        child: Container(
          height: 120.h,
          width: 342.w,
          decoration: BoxDecoration(
            border: BoxBorder.all(
              color: MyColor.colorForBorderInSell,
              width: 1.w,
            ),
            color: MyColor.colorForCardInSell,
            borderRadius: BorderRadius.all(Radius.circular(12.r)),
          ),
          child: Container(
            margin: EdgeInsets.only(top: 15.h, left: 25.w, right: 25.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(widget.icon.icon, color: Color(0xffD4AF37)),
                SizedBox(height: 10.h),
                MyText(
                  yourtext: widget.description,
                  fontFamily: "Manrope",
                  fontStyle: FontStyle.normal,
                  textColor: Color(0xffA8A29E),
                  fontSize: 14.sp,
                  fontWeight: FontWeight.bold,
                ),
                SizedBox(height: 10.h),
                MyText(
                  yourtext: (widget.index == 0 || widget.index == 1)
                      ? widget.number + " \$"
                      : widget.number,
                  fontFamily: "Manrope",
                  fontStyle: FontStyle.normal,
                  textColor: MyColor.colorForTextInSell,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.bold,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
