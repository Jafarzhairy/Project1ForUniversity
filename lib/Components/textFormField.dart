import 'package:flutter/material.dart';

class textFormField extends StatelessWidget {
  final String hint;
  final TextEditingController controller;
  final GlobalKey<FormState> key1;
  final double fontSize;
  final double height;

  final double width;
  const textFormField({
    super.key,
    required this.hint,
    required this.controller,
    required this.key1,
    required this.fontSize,
    required this.height,
    required this.width,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: width,
      child: Form(
        key: key1,
        child: TextFormField(
          style: TextStyle(
            color: Colors.white, // 👈 لون النص اللي بتكتبه
            fontSize: 16,
          ),
          controller: controller,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(
              fontFamily: "Manrope",
              fontSize: fontSize,
              color: Color(0xff57534E),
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
