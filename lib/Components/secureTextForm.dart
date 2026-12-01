import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Controller/SettingController/settingController.dart';

class SecureTextForm extends StatefulWidget {
  final String hint;
  final TextEditingController controller;
  final GlobalKey<FormState> key1;
  final double fontSize;
  final double height;
  final double width;
  final Color color;
  const SecureTextForm({
    super.key,
    required this.hint,
    required this.controller,
    required this.key1,
    required this.fontSize,
    required this.height,
    required this.width,
    required this.color,
  });

  @override
  State<SecureTextForm> createState() => _SecureTextFormState();
}

class _SecureTextFormState extends State<SecureTextForm> {
  bool _isObscure = true;
  @override
  Widget build(BuildContext context) {
    return GetBuilder<SettingsController1>(builder: (controller) => 
      SizedBox(
        height: widget.height.h,
        width: widget.width.w,
        child: Form(
          key: widget.key1,
          child: TextFormField(
            cursorColor: const Color(0xffD4AF37),
            obscureText: _isObscure,
            style: TextStyle(color: MyColor.colorForTextInSell, fontSize: 16.sp),
            controller: widget.controller,
            decoration: InputDecoration(
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(8.r)),
                borderSide: BorderSide(color: Color(0xffD4AF37)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(8.r)),
                borderSide: BorderSide(color: Color(0xff44403C)),
              ),
              suffixIcon: IconButton(
                icon: Icon(_isObscure ? Icons.visibility_off : Icons.visibility),
                onPressed: () {
                  setState(() {
                    _isObscure = !_isObscure;
                  });
                },
              ),
      
              hintText: widget.hint,
              hintStyle: TextStyle(
                fontFamily: "Manrope",
                fontSize: widget.fontSize,
      
                color: Color(0xff57534E),
              ),
      
              filled: true,
              fillColor: widget.color,
            ),
          ),
        ),
      ),
    );
  }
}
