import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Controller/SettingController/settingController.dart';

class AppTextFieldInSell extends StatefulWidget {
  final TextEditingController textEditingController;
  final String title;
  final String hint;
  final bool isReadOnly;
  final VoidCallback? onTextFieldTap;

  const AppTextFieldInSell({
    required this.textEditingController,
    required this.title,
    required this.hint,
    this.isReadOnly = false,
    this.onTextFieldTap,
    super.key,
  });

  @override
  State<AppTextFieldInSell> createState() => _AppTextFieldInSellState();
}

class _AppTextFieldInSellState extends State<AppTextFieldInSell> {
  @override
  Widget build(BuildContext context) {
    return GetBuilder<SettingsController1>(builder: (controller) => 
       Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.title,
            style: TextStyle(
              fontWeight: FontWeight.w800,
              color: MyColor.colorForTextListAddNewInstrumentInSell,
            ),
          ),
          SizedBox(height: 5.h),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(10.r)),
              border: Border.all(color: Color(0xff44403C)),
            ),
            child: TextFormField(
              
              style: TextStyle(color: MyColor.colorForTextInSell),
              controller: widget.textEditingController,
              cursorColor: Colors.black,
              readOnly: widget.isReadOnly,
              onTap: widget.isReadOnly
                  ? () {
                      FocusScope.of(context).unfocus();
                      widget.onTextFieldTap?.call();
                    }
                  : null,
              decoration: InputDecoration(
                filled: true,
                fillColor: MyColor.colorForTextFormFieldInSell,
                contentPadding: EdgeInsets.only(
                  left: 8.w,
                  bottom: 0.h,
                  top: 0.h,
                  right: 15.w,
                ),
                hintText: widget.hint,
      
                hintStyle: TextStyle(
                  color: MyColor.colorForTextListAddNewInstrumentInSell,
                ),
                border: OutlineInputBorder(
                  borderSide: BorderSide(width: 0.w, style: BorderStyle.none),
                  borderRadius: BorderRadius.all(Radius.circular(8.0.r)),
                ),
              ),
            ),
          ),
          SizedBox(height: 15.0.h),
        ],
      ),
    );
  }
}
