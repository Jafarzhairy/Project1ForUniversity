import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Components/MyText.dart';
import 'package:ouron/Controller/ControllerAPI.dart';
import 'package:ouron/Controller/ControllerForCart.dart';
import 'package:ouron/view/Cart.dart';

class Helperforcart extends StatefulWidget {
  final String image;
  final String name;
  final double price;
  int index = 0;
  List<dynamic> id;
  int counter;
  Helperforcart({
    super.key,
    required this.image,
    required this.name,
    required this.price,
    required this.index,
    required this.id,
    required this.counter,
  });

  @override
  State<Helperforcart> createState() => _HelperforcartState();
}

class _HelperforcartState extends State<Helperforcart> {
  ControllerAPI controllerforcart = Get.find<ControllerAPI>();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(left: 24.w, right: 4.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 30.h),
          Container(
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: Color(0xffD4AF37),
                  offset: Offset(6, 6),

                  blurRadius: 10,
                ),
              ],
              borderRadius: BorderRadius.all(Radius.circular(12.r)),
              border: Border.all(color: Color(0xffD4AF37), width: 0.5.w),
            ),
            height: 342.h,
            width: 342.w,
            child: ClipRRect(
              borderRadius: BorderRadiusGeometry.all(Radius.circular(12.r)),
              child: Image.network(widget.image, fit: BoxFit.cover),
            ),
          ),
          SizedBox(height: 10.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              MyText(
                yourtext: "${widget.name}",
                fontFamily: "EB Garamond",
                fontStyle: FontStyle.normal,
                textColor: MyColor.colorForTitleInFavoriteInDark,
                fontSize: 24.sp,
                fontWeight: FontWeight.w200,
              ),
              IconButton(
                onPressed: () {
              controllerforcart.deleteItem(widget.id);
                },
                icon: Icon(Icons.delete_forever, color: Color(0xffD4AF37)),
              ),
            ],
          ),
          MyText(
            yourtext: "\$${widget.price}",
            fontFamily: "EB Garamond",
            fontStyle: FontStyle.normal,
            textColor: Color(0xffD4AF37),
            fontSize: 20.sp,
            fontWeight: FontWeight.w200,
          ),
          SizedBox(height: 20.h),
          Container(
            height: 50.h,
            width: 120.w,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey, width: 0.5.w),
              borderRadius: BorderRadius.all(Radius.circular(20.r)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                // 🔴 زر الناقص
                IconButton(
                  padding: EdgeInsets.zero,
                  constraints: BoxConstraints(),
                  onPressed: () {
                    setState(() {
                      if (widget.counter > 1) {
                        widget.counter--;
                      }
                    });
                  },
                  icon: Icon(
                    Icons.remove,
                    color: Color(0xffD4AF37),
                    size: 24.r,
                  ),
                ),
                SizedBox(width: 5.w),

                // 🟡 عرض الرقم
                MyText(
                  // 👈 هون التعديل السحري لحماية الكود من الكراش
                  yourtext: "${widget.counter}",

                  fontFamily: "EB Garamond",
                  fontStyle: FontStyle.normal,
                  textColor: MyColor.colorForTitleInFavoriteInDark,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w300,
                ),

                IconButton(
                  padding: EdgeInsets.zero,
                  constraints: BoxConstraints(),
                  onPressed: () {
                    setState(() {
                      if (widget.counter < 5) {
                        widget.counter++;
                      }
                    });
                  },
                  icon: Icon(Icons.add, color: Color(0xffD4AF37), size: 24.r),
                ),
                SizedBox(width: 5.w),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
