import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SecureTextForm extends StatefulWidget {
  final String hint;
  final TextEditingController controller;
  final GlobalKey<FormState> key1;
  final double fontSize;
  final double height;
  final double width;
  const SecureTextForm({
    super.key,
    required this.hint,
    required this.controller,
    required this.key1,
    required this.fontSize,
    required this.height,
    required this.width,
  });

  @override
  State<SecureTextForm> createState() => _SecureTextFormState();
}

class _SecureTextFormState extends State<SecureTextForm> {
  bool _isObscure = true;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.height,
      width: widget.width,
      child: Form(
        key: widget.key1,
        child: TextFormField(
          obscureText: _isObscure,
          style: TextStyle(
            color: Colors.white, // 👈 لون النص اللي بتكتبه
            fontSize: 16,
          ),
          controller: widget.controller,
          decoration: InputDecoration(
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
