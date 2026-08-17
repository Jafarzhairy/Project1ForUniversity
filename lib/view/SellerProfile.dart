import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Components/MyText.dart';
import 'package:ouron/Controller/SellerProfileController.dart';

class Sellerprofile extends StatelessWidget {
  final Map<String, dynamic> sellerProfile;
  const Sellerprofile({super.key, required this.sellerProfile});

  static const List<Map<String, dynamic>> instruments = [
    {
      'name': 'Master Violin',
      'description':
          'Handcrafted acoustic violin with warm tone and elegant finish.',
      'price': 1250.0,
      'isForRent': false,
      'image':
          'https://images.unsplash.com/photo-1511379938547-c1f69419868d?auto=format&fit=crop&w=900&q=80',
    },
    {
      'name': 'Classic Guitar',
      'description':
          'Premium spruce top and rosewood body built for rich resonance.',
      'price': 85.0,
      'isForRent': true,
      'image':
          'https://images.unsplash.com/photo-1516280440614-37939bbacd81?auto=format&fit=crop&w=900&q=80',
    },
    {
      'name': 'Professional Saxophone',
      'description':
          'Balanced brass instrument designed for studio and stage performances.',
      'price': 2100.0,
      'isForRent': false,
      'image':
          'https://images.unsplash.com/photo-1525201548942-d8732f6617a0?auto=format&fit=crop&w=900&q=80',
    },
  ];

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
              margin: EdgeInsets.only(top: 32.h, left: 132.w, right: 132.w),
              height: 128.h,
              width: 128.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: MyColor.secondTextColor,
              ),
              child: Image.network(
                sellerProfile["seller_info"]["image"] ??
                    "https://via.placeholder.com/150", // Placeholder image if profile_image is null
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Icon(
                    Icons.person,
                    size: 64.r,
                    color: MyColor.mainColor,
                  );
                },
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
                yourtext: " ${sellerProfile["seller_info"]["name"]} ",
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
            SizedBox(height: 24.h),
            Container(
              width: double.infinity,
              height: 1.h,
              color: MyColor.secondTextColor.withAlpha(50),
            ),
            SizedBox(height: 16.h),
            Container(
              margin: EdgeInsets.only(left: 16.w, right: 16.w),
              child: MyText(
                yourtext: "Instruments",
                fontFamily: 'EBGaramond',
                fontStyle: FontStyle.normal,
                textColor: MyColor.ThirdTextColor,
                fontSize: 30.sp,
                fontWeight: FontWeight.w100,
              ),
            ),
            Container(
              margin: EdgeInsets.only(left: 16.w, right: 16.w, top: 8.h),
              child: MyText(
                yourtext: "Masterworks ready for their first performance.",
                fontFamily: 'Manrope',
                fontStyle: FontStyle.normal,
                textColor: MyColor.secondTextColor,
                fontSize: 16.sp,
                fontWeight: FontWeight.w100,
              ),
            ),
            SizedBox(height: 12.h),
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                itemCount: sellerProfile["products"].length,
                itemBuilder: (context, index) {
                  final instrument =
                      sellerProfile["products"][index];
                  final bool isForRent = instrument['is_for_rent'] == true;

                  return Container(
                    width: double.infinity,
                    height: 176.h,
                    margin: EdgeInsets.only(bottom: 16.h),
                    decoration: BoxDecoration(
                      color: MyColor.CardColor.withAlpha(240),
                      borderRadius: BorderRadius.circular(20.r),
                      boxShadow: [
                        BoxShadow(
                          color: MyColor.ThirdTextColor.withAlpha(40),
                          blurRadius: 12,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(20.r),
                            bottomLeft: Radius.circular(20.r),
                          ),
                          child: SizedBox(
                            width: 132.w,
                            height: 176.h,
                            child: Image.network(
                              instrument['image'] ?? "https://via.placeholder.com/150", // Placeholder image if null
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  color: MyColor.secondTextColor.withAlpha(60),
                                  child: Icon(
                                    Icons.image_not_supported,
                                    color: MyColor.ThirdTextColor,
                                    size: 38.r,
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                        Expanded(
                          child: Padding(
                            padding: EdgeInsets.fromLTRB(
                              12.w,
                              12.h,
                              12.w,
                              10.h,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: MyText(
                                        yourtext: instrument['title'] ?? "No Title",
                                        fontFamily: 'EBGaramond',
                                        fontStyle: FontStyle.normal,
                                        textColor: MyColor.ThirdTextColor,
                                        fontSize: 24.sp,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                    Container(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 8.w,
                                        vertical: 4.h,
                                      ),
                                      decoration: BoxDecoration(
                                        color: isForRent
                                            ? MyColor.darkMode.withAlpha(180)
                                            : MyColor.mainColor,
                                        borderRadius: BorderRadius.circular(
                                          999.r,
                                        ),
                                      ),
                                      child: MyText(
                                        yourtext: isForRent
                                            ? 'FOR RENT'
                                            : 'FOR SALE',
                                        fontFamily: 'Manrope',
                                        fontStyle: FontStyle.normal,
                                        textColor: isForRent
                                            ? MyColor.mainColor
                                            : MyColor.darkMode,
                                        fontSize: 9.sp,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 8.h),
                                Expanded(
                                  child: MyText(
                                    yourtext: instrument['description'],
                                    fontFamily: 'Manrope',
                                    fontStyle: FontStyle.normal,
                                    textColor: MyColor.secondTextColor,
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.normal,
                                  ),
                                ),
                                SizedBox(height: 6.h),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    MyText(
                                      yourtext: isForRent
                                          ? '\$${instrument['rent_price_daily'].toStringAsFixed(0)}' :
                                          '\$${instrument['sale_price'].toStringAsFixed(0)}',
                                      fontFamily: 'EBGaramond',
                                      fontStyle: FontStyle.normal,
                                      textColor: MyColor.darkMode,
                                      fontSize: 24.sp,
                                      fontWeight: FontWeight.normal,
                                    ),
                                    SizedBox(width: 6.w),
                                    MyText(
                                      yourtext: isForRent ? '/ day' : '',
                                      fontFamily: 'Manrope',
                                      fontStyle: FontStyle.normal,
                                      textColor: MyColor.secondTextColor,
                                      fontSize: 11.sp,
                                      fontWeight: FontWeight.normal,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
