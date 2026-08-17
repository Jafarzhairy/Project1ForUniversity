import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Controller/SettingController/settingController.dart';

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
    return GetBuilder<SettingsController1>(
      builder: (controller1) => SizedBox(
        height: height,
        width: width,
        child: Form(
          key: key1,
          child: TextFormField(
            cursorColor: const Color(0xffD4AF37),
            keyboardType: keyBoardType,
            expands: false,
            maxLines: 6,
            textAlignVertical: TextAlignVertical.center,
            style: TextStyle(color: MyColor.colorForTextInSell, fontSize: 16),
            controller: controller,
            decoration: InputDecoration(
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(8)),
                borderSide: BorderSide(color: Color(0xffD4AF37)),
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
              fillColor: MyColor.colorForTextFormFieldInSell,
            ),
          ),
        ),
      ),
    );
  }
}
