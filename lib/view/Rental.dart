import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Components/MyText.dart';
import 'package:ouron/Components/button_helper.dart';
import 'package:ouron/Controller/Rental_Controller.dart';
import 'package:ouron/Controller/SellerProfileController.dart';
import 'package:ouron/view/RentalDetails.dart';

Sellerprofilecontroller sellerProfileController = Get.put(
  Sellerprofilecontroller(),
);

class Rental extends StatelessWidget {
  const Rental({super.key});

  @override
  Widget build(BuildContext context) {
    // حقن الـ Controller في الذاكرة ليكون متاحاً للصفحة ويستدعي الـ API تلقائياً
    final rentalController = Get.put(RentalController());

    return Container(
      width: 390.w,
      height: 850.h,
      decoration: BoxDecoration(
        gradient: RadialGradient(
          tileMode: TileMode.clamp,
          radius: 1,
          center: const Alignment(0.8, 1.4),
          colors: [MyColor.darkMode, MyColor.mainColor.withAlpha(150)],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    margin: EdgeInsets.only(left: 24.w, top: 24.h, right: 24.w),
                    child: MyText(
                      yourtext: "1Rental".tr,
                      fontFamily: "EBGaramond",
                      fontStyle: FontStyle.normal,
                      textColor: MyColor.ThirdTextColor,
                      fontSize: 48,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.only(left: 24.w, top: 14.h, right: 24.w),
                    child: MyText(
                      yourtext: "2Rental".tr,
                      fontFamily: "Manrope",
                      fontStyle: FontStyle.normal,
                      textColor: MyColor.secondTextColor,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                  Center(
                    child: Container(
                      margin: EdgeInsets.only(top: 32.h),
                      width: 340.w,
                      height: 1.h,
                      color: Colors.white.withOpacity(0.2),
                    ),
                  ),
                  // const FilterButton(),
                  // Center(
                  //   child: Container(
                  //     margin: EdgeInsets.only(top: 32.h),
                  //     width: 340.w,
                  //     height: 1.h,
                  //     color: Colors.white.withOpacity(0.2),
                  //   ),
                  // ),

                  // استخدام ListView.builder لعرض البيانات ديناميكياً بناءً على حالة الـ API
                  GetBuilder<RentalController>(
                    builder: (controller) {
                      // 1. حالة التحميل
                      if (controller.isLoading) {
                        return const Center(
                          child: Padding(
                            padding: EdgeInsets.all(40.0),
                            child: CircularProgressIndicator(
                              color: Colors.white,
                            ),
                          ),
                        );
                      }

                      // 2. استخراج قائمة المنتجات من الـ Map المبعوث من السيرفر
                      List<dynamic> products =
                          controller.listOfInstrumentsForRent['data'] ?? [];

                      // 3. حالة عدم وجود بيانات (القائمة فارغة)
                      if (products.isEmpty) {
                        return Center(
                          child: Padding(
                            padding: const EdgeInsets.all(40.0),
                            child: MyText(
                              yourtext: "No instruments available for rent",
                              fontFamily: "Manrope",
                              fontStyle: FontStyle.normal,
                              textColor: MyColor.secondTextColor,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.normal,
                            ),
                          ),
                        );
                      }

                      // 4. بناء القائمة عند نجاح جلب البيانات
                      return ListView.builder(
                        physics:
                            const NeverScrollableScrollPhysics(), // لمنع تعارض التمرير مع الـ SingleChildScrollView
                        shrinkWrap: true, // لتأخذ القائمة حجم عناصرها فقط
                        itemCount: products
                            .length, // الطول الديناميكي حسب البيانات القادمة من السيرفر
                        itemBuilder: (context, index) {
                          final product =
                              products[index]; // بيانات المنتج الحالي
                          final isCardExpanded =
                              controller.expandedIndex == index;

                          return RentalInstrumant(
                            index: index,
                            isExpanded: isCardExpanded,
                            controller: controller,
                            productData:
                                product, // تمرير البيانات لكل كارد على حدة
                          );
                        },
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class FilterButton extends StatelessWidget {
  const FilterButton({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<RentalController>(
      builder: (controller) {
        return Container(
          margin: EdgeInsets.only(left: 22.w, right: 22.w),
          height: 60.h,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: controller.ButtonName.length,
            itemBuilder: (context, index) => Container(
              margin: EdgeInsets.only(top: 24.h, right: 12.w),
              decoration: BoxDecoration(
                border: Border.all(color: MyColor.secondTextColor),
                borderRadius: BorderRadius.circular(999.r),
                color: controller.ButtonSelected[index]
                    ? MyColor.darkMode
                    : MyColor.mainColor,
              ),
              height: 36.h,
              width: 102.w,
              child: MaterialButton(
                onPressed: () {
                  controller.SelectButton(index);
                },
                child: MyText(
                  yourtext: controller.ButtonName[index],
                  fontFamily: "Manrope",
                  fontStyle: FontStyle.normal,
                  textColor: controller.ButtonSelected[index]
                      ? MyColor.mainColor
                      : MyColor.ThirdTextColor,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class RentalInstrumant extends StatelessWidget {
  final int index;
  final bool isExpanded;
  final RentalController controller;
  final Map<String, dynamic> productData; // استقبال الـ Map الخاص بالمنتج

  const RentalInstrumant({
    super.key,
    required this.index,
    required this.isExpanded,
    required this.controller,
    required this.productData,
  });

  @override
  Widget build(BuildContext context) {
    // فك البيانات وتأمينها بقيم افتراضية في حال كانت فارغة من السيرفر
    String productName = productData['title'] ?? 'Unknown Instrument';
    String productPrice = productData['rent_price_daily']?.toString() ?? '0';
    String productDescription =
        productData['description'] ?? 'No description available.';
    String imageUrl = productData['image'][0] ?? '';

    return AnimatedContainer(
      duration: const Duration(milliseconds: 800),
      curve: Curves.easeInOutCirc,
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: MyColor.ThirdTextColor.withAlpha(80),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
        borderRadius: BorderRadius.circular(12.r),
        color: MyColor.CardColor.withAlpha(240),
      ),
      width: 342.w,
      height: isExpanded ? 720.h : 484.h,
      margin: EdgeInsets.only(left: 24.w, top: 24.h, right: 24.w),
      child: Stack(
        children: [
          Container(
            width: 340.w,
            height: 288.h,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(12.r),
                topRight: Radius.circular(12.r),
              ),
            ),
            child: Image.network(
              imageUrl,
              fit: BoxFit.fitHeight,
              errorBuilder: (context, error, stackTrace) {
                return Icon(
                  Icons.broken_image,
                ); // يظهر هذا إذا فشل تحميل الصورة
              },
            ), // عرض صورة السيرفر في حال وجود رابط
            // صورة افتراضية
          ),
          Positioned(
            top: 312.h,
            left: 24.w,
            child: Row(
              children: [
                MyText(
                  yourtext: productName, // الاسم الديناميكي
                  fontFamily: "EBGaramond",
                  fontStyle: FontStyle.normal,
                  textColor: MyColor.ThirdTextColor,
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w100,
                ),
                SizedBox(width: 20.w), // تعديل لتجنب الـ Overflow
                MyText(
                  yourtext: "\$$productPrice", // السعر الديناميكي
                  fontFamily: "EBGaramond",
                  fontStyle: FontStyle.normal,
                  textColor: MyColor.darkMode,
                  fontSize: 20.sp,
                  fontWeight: FontWeight.normal,
                ),
                MyText(
                  yourtext: " / day",
                  fontFamily: "EBGaramond",
                  fontStyle: FontStyle.normal,
                  textColor: MyColor.secondTextColor,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w900,
                ),
              ],
            ),
          ),
          Positioned(
            top: 352.h,
            left: 24.w,
            child: SizedBox(
              height: 40.h,
              width: 292.w,
              child: MyText(
                yourtext: productDescription, // الوصف الديناميكي
                fontFamily: "Manrope",
                fontStyle: FontStyle.normal,
                textColor: MyColor.secondTextColor,
                fontSize: 14.sp,
                fontWeight: FontWeight.normal,
              ),
            ),
          ),
          if (!isExpanded)
            Positioned(
              top: 416.h,
              left: 24.w,
              child: buttonHelper(
                high: 42.h,
                width: 292.w,
                color: MyColor.CardColor.withAlpha(240),
                text: "VIEW DETAILS",
                textsize: 14.sp,
                BorderColor: MyColor.secondTextColor,
                textcolor: MyColor.ThirdTextColor,
                onPressed: () {
                  controller.toggleExpanded(
                    index,
                  ); // تمديد الكارت بناءً على الـ index الخاص به
                },
              ),
            ),
          Positioned(
            top: 16.h,
            left: 16.w,
            child: Container(
              height: 23.h,
              width: 90.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12.r),
                color: MyColor.darkMode,
              ),
              child: Center(
                child: MyText(
                  yourtext: "AVAILABLE",
                  fontFamily: "Manrope",
                  fontStyle: FontStyle.normal,
                  textColor: MyColor.mainColor,
                  fontSize: 10.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          if (isExpanded) ...[
            Positioned(
              top: 432.h,
              left: 24.w,
              child: MyText(
                yourtext: "TERMS & CONDITIONS",
                fontFamily: "Manrope",
                fontStyle: FontStyle.normal,
                textColor: MyColor.ThirdTextColor,
                fontSize: 14,
                fontWeight: FontWeight.normal,
              ),
            ),
            Positioned(
              top: 472.h,
              left: 24.w,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.check, size: 20.w, color: MyColor.darkMode),
                  SizedBox(width: 8.w),
                  SizedBox(
                    height: 108.h,
                    width: 276.w,
                    child: MyText(
                      yourtext: "Professional tuning included before delivery.",
                      fontFamily: "Manrope",
                      fontStyle: FontStyle.normal,
                      textColor: MyColor.secondTextColor,
                      fontSize: 14,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              top: 524.h,
              left: 24.w,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Icon(Icons.check, size: 20.w, color: MyColor.darkMode),
                  SizedBox(width: 8.w),
                  SizedBox(
                    height: 108.h,
                    width: 276.w,
                    child: MyText(
                      yourtext: "Climate-controlled transport required.",
                      fontFamily: "Manrope",
                      fontStyle: FontStyle.normal,
                      textColor: MyColor.secondTextColor,
                      fontSize: 14,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              top: 576.h,
              left: 24.w,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Icon(Icons.check, size: 20.w, color: MyColor.darkMode),
                  SizedBox(width: 8.w),
                  SizedBox(
                    height: 108.h,
                    width: 276.w,
                    child: MyText(
                      yourtext: "Full insurance coverage mandatory.",
                      fontFamily: "Manrope",
                      fontStyle: FontStyle.normal,
                      textColor: MyColor.secondTextColor,
                      fontSize: 14,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              top: 628.h,
              left: 24.w,
              child: buttonHelper(
                high: 56,
                width: 276,
                color: MyColor.darkMode,
                text: "RENT NOW",
                textsize: 16,
                BorderColor: MyColor.darkMode,
                textcolor: MyColor.mainColor,
                onPressed: () {
                  sellerProfileController.getSellerProfile(
                    productData['owner_id'],
                  );

                  Get.to(
                    Rentaldetails(productData: productData),
                  ); // تمرير بيانات المنتج إلى صفحة التفاصيل
                },
              ),
            ),
          ],
        ],
      ),
    );
  }
}
