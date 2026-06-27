import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Components/MyText.dart';


class Infoforsell extends StatefulWidget {
  const Infoforsell({super.key});

  @override
  State<Infoforsell> createState() => _InfoforsellState();
}

class _InfoforsellState extends State<Infoforsell> {
  String dateOFStarting = "12/12/2020";
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(12.r)),
          ),
          height: 120.h,
          width: 89.w,
          child: ClipRRect(
            borderRadius: BorderRadius.all(Radius.circular(12.r)),
            child: Image.asset("images/images (1).jpg", fit: BoxFit.cover),
          ),
        ),
        Container(
          height: 120.h,
          width: 170.w,
          margin: EdgeInsets.only(left: 24.w, right: 24.w),
          child: Column(
            // mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MyText(
                yourtext: "Seller Level",
                fontFamily: "Manrope",
                fontStyle: FontStyle.normal,
                textColor: Color(0xffD4AF37),
                fontSize: 14.sp,
                fontWeight: FontWeight(1),
              ),

              MyText(
                yourtext: """Premium Seller""",
                fontFamily: "Manrope",
                fontStyle: FontStyle.normal,
                textColor: MyColor.colorForTextInSellInDark,
                fontSize: 24.sp,
                fontWeight: FontWeight.bold,
              ),
              MyText(
                yourtext: """Member From $dateOFStarting """,
                fontFamily: "Manrope",
                fontStyle: FontStyle.normal,
                textColor: Color(0xff605850),
                fontSize: 14.sp,
                fontWeight: FontWeight(1),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
