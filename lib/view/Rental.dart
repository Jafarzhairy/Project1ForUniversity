import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Components/MyText.dart';
import 'package:ouron/Components/button_helper.dart';
import 'package:ouron/Controller/Rental_Controller.dart';
import 'package:ouron/Controller/SellerProfileController.dart';
import 'package:ouron/Controller/SettingController/settingController.dart';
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

    return GetBuilder<SettingsController1>(
      builder: (controller12) => Container(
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
              // 🌟 1. حساس السحب (علشان بس ينزل لتحت يجيب داتا جديدة - Load More)
              // 🌟 1. حساس السحب (المعدّل والمحمي 100%)
              // 🌟 1. حساس السحب (المعدل ليشتغل دائماً حتى بعد التنقل بين الشاشات)
              child: NotificationListener<ScrollNotification>(
                onNotification: (ScrollNotification scrollInfo) {
                  // شلنا شرط الـ ScrollUpdateNotification القاسي وكبرنا مسافة الاستشعار لـ 50
                  if (scrollInfo.metrics.axis == Axis.vertical &&
                      scrollInfo.metrics.maxScrollExtent > 0 &&
                      scrollInfo.metrics.pixels >=
                          scrollInfo.metrics.maxScrollExtent - 50) {
                    // نتأكد إنه ما عم يحمل حالياً عشان ما يضرب الـ API مرتين
                    if (!rentalController.isLoadingMore) {
                      print("🔥 يلا نحمل الصفحة التانية تبع الإيجار...");
                      rentalController.loadMoreRentals();
                    }
                  }
                  return false;
                },
                // 🌟 2. السحب من فوق للتحديث الكامل (Pull to refresh)
                child: RefreshIndicator(
                  color: Colors.blue,
                  backgroundColor: Colors.white,
                  onRefresh: () async {
                    print("جاري تحديث منتجات الإيجار...");
                    await rentalController.refreshData();
                  },
                  child: SingleChildScrollView(
                    // ⚠️ ضروري لضمان عمل السحب دائماً حتى لو كانت العناصر قليلة
                    physics: const AlwaysScrollableScrollPhysics(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          margin: EdgeInsets.only(
                            left: 24.w,
                            top: 24.h,
                            right: 24.w,
                          ),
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
                          margin: EdgeInsets.only(
                            left: 24.w,
                            top: 14.h,
                            right: 24.w,
                          ),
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
                        GetBuilder<RentalController>(
                          builder: (controller) {
                            // 1. حالة التحميل الأساسية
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

                            // 2. استخدام اللستة الجديدة اللي عملناها بالكونترولر
                            List<dynamic> products = controller.rentalProducts;

                            // 3. حالة عدم وجود بيانات
                            if (products.isEmpty) {
                              return Center(
                                child: Padding(
                                  padding: const EdgeInsets.all(40.0),
                                  child: MyText(
                                    yourtext:
                                        "No instruments available for rent",
                                    fontFamily: "Manrope",
                                    fontStyle: FontStyle.normal,
                                    textColor: MyColor.secondTextColor,
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.normal,
                                  ),
                                ),
                              );
                            }

                            // 4. عرض المنتجات
                            return ListView.builder(
                              physics: const NeverScrollableScrollPhysics(),
                              shrinkWrap: true,
                              // 🌟 ضفنا 1 عشان نعرض دائرة التحميل تحت
                              itemCount:
                                  products.length +
                                  (controller.isLoadingMore ? 1 : 0),
                              itemBuilder: (context, index) {
                                // 🌟 رسم دائرة التحميل الزرقاء بس يوصل للآخر ويكون عم يحمل
                                if (index == products.length) {
                                  return Padding(
                                    padding: EdgeInsets.symmetric(
                                      vertical: 20.h,
                                    ),
                                    child: const Center(
                                      child: CircularProgressIndicator(
                                        color: Colors.blue,
                                      ),
                                    ),
                                  );
                                }

                                final product = products[index];
                                final isCardExpanded =
                                    controller.expandedIndex == index;

                                return RentalInstrumant(
                                  index: index,
                                  isExpanded: isCardExpanded,
                                  controller: controller,
                                  productData: product,
                                );
                              },
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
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
    String imageUrl = '';

    if (productData['image'] != null && productData['image'].isNotEmpty) {
      imageUrl = productData['image'][0];
    }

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
            child: imageUrl.isNotEmpty
                ? Image.network(
                    imageUrl,
                    fit: BoxFit.fitHeight,
                    errorBuilder: (context, error, stackTrace) {
                      return Icon(Icons.broken_image, size: 50.sp);
                    },
                  )
                : Icon(Icons.image_not_supported, size: 50.sp),
          ),
          Positioned(
            top: 312.h,
            left: 24.w,
            child: Row(
              children: [
                MyText(
                  yourtext: productName,
                  fontFamily: "EBGaramond",
                  fontStyle: FontStyle.normal,
                  textColor: MyColor.ThirdTextColor,
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w100,
                ),
                SizedBox(width: 20.w),
                MyText(
                  yourtext: "\$$productPrice",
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
                yourtext: productDescription,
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
                  controller.toggleExpanded(index);
                },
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

                  Get.to(Rentaldetails(productData: productData));
                },
              ),
            ),
          ],
        ],
      ),
    );
  }
}
