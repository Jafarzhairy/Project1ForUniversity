import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ouron/Components/MyInfoInSellPage.dart';


class Forlistviewinfo extends StatefulWidget {
  const Forlistviewinfo({super.key});

  @override
  State<Forlistviewinfo> createState() => _ForlistviewinfoState();
}
List sellOrder = [
  {
    "icon": Icon(Icons.request_page, color: Color(0xffD4AF37)),
    "description": "Total Price",
    "number": "1000",
  },
  {
    "icon": Icon(Icons.receipt_long_outlined, color: Color(0xffD4AF37)),
    "description": "Rent Requests",
    "number": "12",
  },
  {
    "icon": Icon(Icons.store_mall_directory_rounded, color: Color(0xffD4AF37)),
    "description": "Sell Requests",
    "number": "1000",
  },
];
class _ForlistviewinfoState extends State<Forlistviewinfo> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 450.h,
      width: 342.w,
      child: ListView.separated(
        physics: NeverScrollableScrollPhysics(),
        shrinkWrap: false,
        separatorBuilder: (context, index) => Container(height: 20.h),
        itemCount: sellOrder.length,
        itemBuilder: (context, index) {
          return Myinfoinsellpage(
            index: index,
            icon: sellOrder[index]["icon"],
            description: sellOrder[index]["description"],
            number: sellOrder[index]["number"],
          );
        },
      ),
    );
  }
}
