import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Components/MyText.dart';

class Sellerprofile extends StatelessWidget {
  const Sellerprofile({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: MyColor.mainColor,
        appBar: AppBar(
          iconTheme: IconThemeData(color: MyColor.secondTextColor, size: 24.r),
          centerTitle: true,
          backgroundColor: MyColor.mainColor,
          title: Container(
            margin: EdgeInsets.only(top: 16.h),
            child: MyText(
              yourtext: "Seller Profile",
              fontFamily: 'EBGaramond',
              fontStyle: FontStyle.normal,
              textColor: MyColor.secondTextColor,
              fontSize: 18,
              fontWeight: FontWeight.normal,
            ),
          ),
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              margin: EdgeInsets.only(top: 48.h, left: 132.w, right: 132.w),
              height: 128.h,
              width: 128.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: MyColor.secondTextColor,
              ),
            ),
            Container(
              margin: EdgeInsets.only(top: 24.h, left: 112.w, right: 112.w),
              width: 173.w,
              height: 29.h,
              decoration: BoxDecoration(
                color: MyColor.darkMode.withAlpha(50),
                borderRadius: BorderRadius.all(Radius.circular(9999.r)),
              ),
              child: Row(
                children: [
                  Container(
                    width: 21.w,
                    height: 21.h,
                    margin: EdgeInsets.only(left: 8.w),
                    decoration: BoxDecoration(
                      color: MyColor.darkMode,
                      borderRadius: BorderRadius.all(Radius.circular(9999.r)),
                    ),
                    child: Center(child: Icon(Icons.check, size: 14.r)),
                  ),
                  SizedBox(width: 16.w),
                  MyText(
                    yourtext: "VERIFIED ARTISAN",
                    fontFamily: 'Manrope',
                    fontStyle: FontStyle.normal,
                    textColor: MyColor.darkMode,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ],
              ),
            ),
            SizedBox(height: 24.h),
            Align(
              alignment: AlignmentGeometry.center,
              child: MyText(
                yourtext: "Master Luthier Elias Thorne",
                fontFamily: 'EBGaramond',
                fontStyle: FontStyle.normal,
                textColor: MyColor.ThirdTextColor,
                fontSize: 30.sp,
                fontWeight: FontWeight.normal,
              ),
            ),
            SizedBox(height: 16.h),
            Container(
              margin: EdgeInsets.only(left: 112.w, right: 112.w),
              child: Row(
                children: [
                  Icon(Icons.star, size: 20.r, color: MyColor.darkMode),
                  SizedBox(width: 4.w),
                  MyText(
                    yourtext: "4.9",
                    fontFamily: "Manrope",
                    fontStyle: FontStyle.normal,
                    textColor: MyColor.secondTextColor,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.normal,
                  ),
                  SizedBox(width: 4.w),
                  MyText(
                    yourtext: "(120 Reviews)",
                    fontFamily: "Manrope",
                    fontStyle: FontStyle.normal,
                    textColor: MyColor.secondTextColor,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.normal,
                  ),
                ],
              ),
            ),
            SizedBox(height: 48.h),
            Container(
              width: double.infinity,
              height: 1.h,
              color: MyColor.secondTextColor.withAlpha(50),
            ),
            SizedBox(height: 48.h),
            Container(
              margin: EdgeInsets.only(left: 16.w, right: 16.w),
              child: MyText(
                yourtext: "Currently Available",
                fontFamily: 'EBGaramond',
                fontStyle: FontStyle.normal,
                textColor: MyColor.ThirdTextColor,
                fontSize: 30.sp,
                fontWeight: FontWeight.w100,
              ),
            ),
            Container(
              margin: EdgeInsets.only(left: 16.w, right: 16.w, top: 16.h),
              child: MyText(
                yourtext: "Masterworks ready for their first performance.",
                fontFamily: 'Manrope',
                fontStyle: FontStyle.normal,
                textColor: MyColor.secondTextColor,
                fontSize: 16.sp,
                fontWeight: FontWeight.w100,
              ),
            ),
            
          ],
        ),
      ),
    );
  }
}
