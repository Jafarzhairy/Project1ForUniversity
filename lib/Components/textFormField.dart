import 'package:flutter/material.dart';

class textFormField extends StatelessWidget {
  final String hint;
  final TextEditingController controller;
  final GlobalKey<FormState> key1;
  final double fontSize;
  final double height;
  final Color color;
  TextInputType? keyBoardType;

  final double width;
  textFormField({
    super.key,
    required this.hint,
    required this.controller,
    required this.key1,
    required this.fontSize,
    required this.height,
    required this.width,
    required this.color,
    this.keyBoardType,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: width,
      child: Form(
        key: key1,
        child: TextFormField(
          keyboardType: keyBoardType,
          expands: false,
          maxLines: 6,
          textAlignVertical: TextAlignVertical.center,
          style: TextStyle(
            color: Colors.white, 
            fontSize: 16,
          ),
          controller: controller,
          decoration: InputDecoration(
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(8)),
              borderSide: BorderSide(color: Color(0xff44403C)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(8)),
              borderSide: BorderSide(color: Color(0xff44403C)),
            ),

            hintText: hint,

            hintStyle: TextStyle(
              fontFamily: "Manrope",
              fontSize: fontSize,
              color: color,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(8)),
              borderSide: BorderSide(color: Color(0xff44403C)),
            ),
            filled: true,
            fillColor: Color(0xff1C1917).withValues(alpha: 50),
          ),
        ),
      ),
    );
  }
}
