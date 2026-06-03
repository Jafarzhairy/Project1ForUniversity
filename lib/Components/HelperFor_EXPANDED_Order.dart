import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ouron/Components/MyText.dart';

class HelperforExpandedOrder extends StatelessWidget {
  final String image;
  final String name;
  final double price; // ممكن تغيرها لـ "استئجار" حسب نوع الطلب

  const HelperforExpandedOrder({
    super.key,
    required this.image,
    required this.name,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Color(0xff1C1A18),
        borderRadius: BorderRadius.all(Radius.circular(12.r)),
      ),
      width: 320.w,
      child: Row(
        //  crossAxisAlignment: CrossAxisAlignment.min,
        children: [
          Container(
            height: 80.h,
            width: 80.w,
            padding: EdgeInsets.all(8.r),

            decoration: BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(12.r)),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.all(Radius.circular(12.r)),
              child: Image.asset(image, fit: BoxFit.cover),
            ),
          ),

          MyText(
            yourtext: name,
            fontFamily: "Manrope",
            textColor: Colors.white,
            fontSize: 14.sp,
            fontWeight: FontWeight.bold,
            fontStyle: FontStyle.italic,
          ),
          SizedBox(height: 10.h),
          // حط الـ Widgets تبعوتك هون...
          MyText(
            yourtext: "\$ $price", // أو "استئجار" حسب نوع الطلب
            fontFamily: "Manrope",
            textColor: Colors.white,
            fontSize: 14.sp,
            fontWeight: FontWeight.bold,
            fontStyle: FontStyle.italic,
          ),
        ],
      ),
    );
  }
}
