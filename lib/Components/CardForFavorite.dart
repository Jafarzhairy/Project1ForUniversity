import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Components/MyText.dart';

class Cardforfavorite extends StatefulWidget {
  final String imagepath;
  final String nameINstrument;
  final double price;
  const Cardforfavorite({
    super.key,
    required this.imagepath,
    required this.nameINstrument,
    required this.price,
  });

  @override
  State<Cardforfavorite> createState() => _CardforfavoriteState();
}

class _CardforfavoriteState extends State<Cardforfavorite> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: MyColor.colorForCardBackGroundInFavoriteInDark,
        borderRadius: BorderRadius.all(Radius.circular(12.r)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              SizedBox(
                height: 255.h,
                width: 340.w,
                child: ClipRRect(
                  borderRadius: BorderRadius.all(Radius.circular(12.r)),
                  child: Image.asset(widget.imagepath, fit: BoxFit.cover),
                ),
              ),

              InkWell(
                onTap: () {},
                child: Container(
                  margin: EdgeInsets.only(left: 295.w, top: 10.h),
                  alignment: Alignment.center,
                  height: 36.h,
                  width: 35.w,
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        blurRadius: 4,
                        color: MyColor.colorForBackGrounIconInFavoriteInDark,
                      ),
                    ],
                    color: MyColor.colorForBackGrounIconInFavoriteInDark,
                    borderRadius: BorderRadius.all(Radius.circular(36.r)),
                  ),
                  child: Icon(Icons.favorite, color: Color(0xffEAB308)),
                ),
              ),
            ],
          ),
          SizedBox(height: 10.h),
          Container(
            margin: EdgeInsets.only(left: 12.w),
            child: MyText(
              yourtext: widget.nameINstrument,
              fontFamily: "EB Garamond",
              fontStyle: FontStyle.normal,
              textColor: MyColor.colorForNameInstrumentInFavoriteInDark,
              fontSize: 24.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
          SizedBox(height: 5.h),
          Container(
            margin: EdgeInsets.only(left: 12.w),
            child: MyText(
              yourtext: "\$${widget.price.toStringAsFixed(2)}",
              fontFamily: "Manrope",
              fontStyle: FontStyle.normal,
              textColor: MyColor.colorForPriceInFavoriteInDark,
              fontSize: 16.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
          SizedBox(height: 24 .h),
        ],
      ),
    );
  }
}
