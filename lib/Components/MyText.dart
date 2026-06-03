import 'package:flutter/material.dart';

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
    return Text(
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
    );
  }
}
