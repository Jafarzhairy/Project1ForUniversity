import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Components/MyText.dart';
import 'package:ouron/Controller/SellerProfileController.dart';
import 'package:ouron/Controller/SettingController/settingController.dart';

class Sellerprofile extends StatelessWidget {
  final Map<String, dynamic> sellerProfile;
  const Sellerprofile({super.key, required this.sellerProfile});

  @override
  Widget build(BuildContext context) {
    // 🌟 حماية آمنة لجلب بيانات التاجر لتجنب الـ Null
    final sellerInfo = sellerProfile["seller_info"] ?? {};
    final String sellerName = sellerInfo["name"] ?? "Unknown Seller";
    final double rating =
        double.tryParse(sellerInfo["rating"]?.toString() ?? '0') ??
        0.0; // 🌟 حماية آمنة للـ rating
    // 🌟 حماية آمنة للصورة (فحص الـ null أولاً ثم الـ empty)
    final String? sellerImage = sellerInfo["image"];
    final bool hasValidImage =
        sellerImage != null && sellerImage.toString().isNotEmpty;

    // 🌟 حماية آمنة لقائمة المنتجات
    final List products = sellerProfile["products"] ?? [];

    return GetBuilder<SettingsController1>(
      builder: (controller) => SafeArea(
        child: Scaffold(
          backgroundColor: MyColor.mainColor,
          appBar: AppBar(
            iconTheme: IconThemeData(
              color: MyColor.secondTextColor,
              size: 24.r,
            ),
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
              // صورة التاجر الآمنة
              Container(
                margin: EdgeInsets.only(top: 32.h, left: 132.w, right: 132.w),
                height: 128.h,
                width: 128.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: MyColor.secondTextColor,
                ),
                child: hasValidImage
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(40.r),
                        child: Image.network(
                          sellerImage,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Image.asset(
                              'images/images123.png',
                              fit: BoxFit.cover,
                            );
                          },
                        ),
                      )
                    : ClipRRect(
                        borderRadius: BorderRadius.circular(40.r),
                        child: Image.asset(
                          'images/images123.png',
                          fit: BoxFit.cover,
                        ),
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
                alignment: Alignment.center,
                child: MyText(
                  yourtext: " $sellerName ",
                  fontFamily: 'EBGaramond',
                  fontStyle: FontStyle.normal,
                  textColor: MyColor.ThirdTextColor,
                  fontSize: 30.sp,
                  fontWeight: FontWeight.normal,
                ),
              ),
              SizedBox(height: 16.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.star, size: 20.r, color: MyColor.darkMode),
                  SizedBox(width: 4.w),
                  MyText(
                    yourtext: " ${rating.toStringAsFixed(1)}",
                    fontFamily: "Manrope",
                    fontStyle: FontStyle.normal,
                    textColor: MyColor.secondTextColor,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.normal,
                  ),
                  SizedBox(width: 4.w),
                ],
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
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 8.h,
                  ),
                  itemCount: products.length,
                  itemBuilder: (context, index) {
                    final instrument = products[index];
                    final bool isForRent = instrument['is_for_rent'] == true;

                    // 🌟 حماية السعر (تحويل آمن لـ double مهما اجا نوعه من السيرفر)
                    double priceVal = 0.0;
                    if (isForRent) {
                      priceVal =
                          double.tryParse(
                            instrument['rent_price_daily']?.toString() ?? '0',
                          ) ??
                          0.0;
                    } else {
                      priceVal =
                          double.tryParse(
                            instrument['sale_price']?.toString() ?? '0',
                          ) ??
                          0.0;
                    }

                    final String imageUrl =
                        (instrument['image'] != null &&
                            instrument['image'].isNotEmpty)
                        ? instrument['image']
                        : "";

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
                              child: imageUrl.isNotEmpty
                                  ? Image.network(
                                      imageUrl,
                                      fit: BoxFit.cover,
                                      errorBuilder:
                                          (context, error, stackTrace) {
                                            return Container(
                                              color: MyColor.secondTextColor
                                                  .withAlpha(60),
                                              child: Icon(
                                                Icons.image_not_supported,
                                                color: MyColor.ThirdTextColor,
                                                size: 38.r,
                                              ),
                                            );
                                          },
                                    )
                                  : Container(
                                      color: MyColor.secondTextColor.withAlpha(
                                        60,
                                      ),
                                      child: Icon(
                                        Icons.image_not_supported,
                                        color: MyColor.ThirdTextColor,
                                        size: 38.r,
                                      ),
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
                                          yourtext:
                                              instrument['title'] ?? "No Title",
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
                                      yourtext: instrument['description'] ?? "",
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
                                        // 🌟 استخدام السعر المحسوب بشكل آمن
                                        yourtext:
                                            '\$${priceVal.toStringAsFixed(0)}',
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
      ),
    );
  }
}
