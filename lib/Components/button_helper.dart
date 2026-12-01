import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:ouron/Controller/SettingController/settingController.dart';

class buttonHelper extends StatelessWidget {
  final double high;
  final double width;
  final Color color;
  final String text;
  final double textsize;
  final Color BorderColor;
  final Color textcolor;
  final VoidCallback? onPressed;

  const buttonHelper({
    super.key,
    required this.high,
    required this.width,            
    required this.color,
    required this.text,
    required this.textsize,
    required this.BorderColor,
    required this.textcolor,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SettingsController1>(builder: (controller) => 
      Container(
        height: high,
        width: width,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: color,
          border: Border.all(color: BorderColor, width: 1),
        ),
        child: MaterialButton(
          onPressed: onPressed,
          child: Text(
            text,
            style: TextStyle(
              fontSize: textsize,
              color: textcolor,
              fontFamily: "Manrope",
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
