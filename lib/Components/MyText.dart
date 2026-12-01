import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:ouron/Controller/SettingController/settingController.dart';

class MyText extends StatelessWidget {
  final String yourtext;
  final String fontFamily;
  final FontStyle fontStyle;
  final Color textColor;
  final double fontSize;
  final FontWeight fontWeight;
  const MyText({
    super.key,
    required this.yourtext,
    required this.fontFamily,
    required this.fontStyle,
    required this.textColor,
    required this.fontSize,
    required this.fontWeight,
  });

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SettingsController1>(builder: (controller) => 
       Text(
        yourtext,
        style: TextStyle(
          height: 0,
          fontFamily: fontFamily,
          fontStyle: fontStyle,
          color: textColor,
          fontSize: fontSize,
          fontWeight: fontWeight,
          decoration: TextDecoration.none,
        ),
      ),
    );
  }
}
