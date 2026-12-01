// import 'dart:js_interop';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ouron/Components/HelperFor_EXPANDED_Order.dart';
import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Components/MyText.dart';
import 'package:ouron/Components/TimerController.dart';
import 'package:ouron/Components/button_helper.dart';
import 'package:ouron/Controller/OrdersController.dart';
import 'package:ouron/Controller/SettingController/settingController.dart'; // 🌟 تأكد من المسار

class Helperformyorders extends StatefulWidget {
  final String image;
  final String price;
  final String date;
  final int index;
  String status;
  final String timeFromBackend;

  final List buyItems;
  final List rentItems;
  final String transactionId;

  Helperformyorders({
    super.key,
    required this.image,
    required this.price,
    required this.date,
    required this.index,
    required this.status,
    required this.timeFromBackend,
    required this.buyItems,
    required this.rentItems,
    required this.transactionId,
  });

  @override
  State<Helperformyorders> createState() => _HelperformyordersState();
}

class _HelperformyordersState extends State<Helperformyorders> {
  final TimerController timerController = Get.find<TimerController>();

  bool isExpanded = false;
  String selectedType = "";

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      timerController.initTimerForOrder(
        widget.index,
        widget.timeFromBackend,
        widget.status,
      );
    });
  }

  void toggleExpansion(String type) {
    setState(() {
      if (isExpanded && selectedType == type) {
        isExpanded = false;
      } else {
        isExpanded = true;
        selectedType = type;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // 🌟 استلام القوائم الحقيقية بدل الوهمية
    List activeList = selectedType == "Buying"
        ? widget.buyItems
        : widget.rentItems;

    return Container(
      decoration: BoxDecoration(
        color: (widget.status.toLowerCase() == "onway")
            ? const Color.fromARGB(255, 54, 77, 55)
            : (widget.status.toLowerCase() == "pending")
            ? const Color.fromARGB(255, 79, 70, 45)
            : (widget.status.toLowerCase() == "reached")
            ? const Color.fromARGB(255, 82, 158, 67)
            : const Color.fromARGB(255, 93, 82, 82),
        borderRadius: BorderRadius.all(Radius.circular(12.sp)),
      ),
      width: 320.w,
      padding: EdgeInsets.only(bottom: 10.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              SizedBox(width: 10.w),
              Column(
                children: [
                  Container(
                    margin: EdgeInsets.only(top: 10.h),
                    height: 80,
                    width: 90,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(12.sp)),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.all(Radius.circular(12.sp)),
                      child: widget.image.startsWith('http')
                          ? Image.network(widget.image, fit: BoxFit.cover)
                          : Image.asset(widget.image, fit: BoxFit.cover),
                    ),
                  ),
                  SizedBox(height: 5.h),
                  Obx(() {
                    final currentTime =
                        timerController.formattedRemainingTimes[widget.index] ??
                        "";

                    bool isTimeFinished =
                        (currentTime == "00:00" || currentTime == "00:00:00");
                    bool isReached = widget.status.toLowerCase() == "reached";

                    if (isReached) {
                      return InkWell(
                        onTap: () async {
                          await Get.find<OrdersController>().confirmDelivery(
                            widget.transactionId,
                            widget.index,
                          );
                        },
                        child: buttonHelper(
                          high: 23.h,
                          width: 85.w,
                          color: Colors.green,
                          text: "I Get it",
                          textsize: 11.sp,
                          BorderColor: Colors.green,
                          textcolor: Colors.white,
                        ),
                      );
                    }
                    return const SizedBox.shrink();
                  }),
                ],
              ),
              SizedBox(width: 20.w),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 10.h),
                  Row(
                    children: [
                      MyText(
                        yourtext: "Order  ${widget.index + 1}",
                        fontFamily: "Manrope",
                        fontStyle: FontStyle.normal,
                        textColor: MyColor.ColorForTextInShop,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold,
                      ),
                      if (widget.status.toLowerCase() == "onway")
                        Container(
                          margin: EdgeInsets.only(left: 20.w),
                          child: Obx(() {
                            String timeToShow =
                                timerController.formattedRemainingTimes[widget
                                    .index] ??
                                "00:00";
                            return MyText(
                              yourtext: "Remaining {$timeToShow}",
                              fontFamily: "Manrope",
                              fontStyle: FontStyle.normal,
                              textColor: const Color(0xffD4AF37),
                              fontSize: 12.sp,
                              fontWeight: FontWeight.bold,
                            );
                          }),
                        ),
                    ],
                  ),
                  SizedBox(height: 10.h),
                  Row(
                    children: [
                      InkWell(
                        onTap: () => toggleExpansion("Buying"),
                        child: buttonHelper(
                          high: 30,
                          width: 80,
                          color: MyColor.colorForButtonInMyOrders,
                          text: "Buying",
                          textsize: 12.r,
                          BorderColor: MyColor.colorForButtonInMyOrders,
                          textcolor: const Color(0xffD4AF37),
                        ),
                      ),
                      SizedBox(width: 30.w),
                      InkWell(
                        onTap: () => toggleExpansion("Renting"),
                        child: buttonHelper(
                          high: 30,
                          width: 80,
                          color: MyColor.colorForButtonInMyOrders,
                          text: "Renting",
                          textsize: 12.r,
                          BorderColor: MyColor.colorForButtonInMyOrders,
                          textcolor: const Color(0xffD4AF37),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10.h),
                  Row(
                    children: [
                      MyText(
                        yourtext: widget.date.split(" ")[0],
                        fontFamily: "Manrope",
                        fontStyle: FontStyle.normal,
                        textColor: MyColor.ColorForTextInShop,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w300,
                      ),
                      SizedBox(width: 20.w),
                      MyText(
                        yourtext: "Status :",
                        fontFamily: "Manrope",
                        fontStyle: FontStyle.normal,
                        textColor: MyColor.ColorForTextInShop,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w300,
                      ),
                      MyText(
                        yourtext: widget.status.toLowerCase(),
                        fontFamily: "Manrope",
                        fontStyle: FontStyle.normal,
                        textColor: MyColor.ColorForTextInShop,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),

          AnimatedSize(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            child: isExpanded
                ? Container(
                    height: 400,
                    width: double.infinity,
                    margin: EdgeInsets.only(top: 15.h, left: 10.w, right: 10.w),
                    padding: EdgeInsets.all(10.w),
                    decoration: BoxDecoration(
                      color: Colors.black12,
                      borderRadius: BorderRadius.circular(8.sp),
                    ),
                    child: ListView.separated(
                      itemCount: activeList.length,
                      itemBuilder: (context, index) {
                        return HelperforExpandedOrder(
                          image:
                              activeList[index]['product_image'] ??
                              "images/photo.png",
                          name: activeList[index]['product_name'] ?? "Unknown",
                          price:
                              double.tryParse(
                                activeList[index]['unit_price'].toString(),
                              ) ??
                              0.0,
                          // 🌟 هون السحر الأول: منبعتله إذا هي إيجار ولا شراء
                          isRenting: selectedType == "Renting",
                          // 🌟 منجيب الـ end_date إذا كان موجود، وإذا لا منبعت التاريخ العادي أو فاضي
                          endDate:
                              activeList[index]['end_date'] ??
                              widget.date.split(" ")[0],
                          user_id: activeList[index]['user_id'] ?? 0,
                        );
                      },
                      separatorBuilder: (context, index) =>
                          SizedBox(height: 10.h),
                    ),
                  )
                : const SizedBox.shrink(),
          ),
          Container(
            margin: EdgeInsets.only(left: 10.w, right: 10.w, top: 10.h),
            child: Text(
              "Your Cart Number : ${widget.transactionId.substring(0, 8)}",
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ===============================================
// 🌟 كلاس التمدد (معدّل لإخفاء التاريخ في حال الشراء)
// ===============================================
class HelperforExpandedOrder extends StatelessWidget {
  final String image;
  final String name;
  final String endDate;
  final double price;
  final int user_id;
  final bool isRenting; // 🌟 ضفنا هاد المتغير لنعرف نخفي أو نعرض

  const HelperforExpandedOrder({
    super.key,
    required this.image,
    required this.name,
    required this.price,
    required this.endDate,
    required this.isRenting,
    required this.user_id, // 🌟 مطلوب إجبارياً
  });

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SettingsController1>(
      builder: (controller) => Container(
        decoration: BoxDecoration(
          color: const Color(0xff1C1A18),
          borderRadius: BorderRadius.all(Radius.circular(12.r)),
        ),
        width: 320.w,
        child: Row(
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
                child: image.startsWith('http')
                    ? Image.network(image, fit: BoxFit.cover)
                    : Image.asset(image, fit: BoxFit.cover),
              ),
            ),
            Column(
              children: [
                MyText(
                  yourtext: name,
                  fontFamily: "Manrope",
                  textColor: Colors.white,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.bold,
                  fontStyle: FontStyle.italic,
                ),
                SizedBox(height: 10.h),
                MyText(
                  yourtext: "\$ $price",
                  fontFamily: "Manrope",
                  textColor: Colors.white,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.bold,
                  fontStyle: FontStyle.italic,
                ),
              ],
            ),
            SizedBox(width: 20.w),
            Column(
              mainAxisAlignment: MainAxisAlignment.center, // للترتيب بالمنتصف
              children: [
                // 🌟 السحر التاني هون: ما رح ينعرض هاد النص إلا إذا كان المستخدم ضاغط Renting
                if (isRenting) ...[
                  MyText(
                    yourtext: "End Date: $endDate",
                    fontFamily: "Manrope",
                    textColor: Colors.white,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.bold,
                    fontStyle: FontStyle.italic,
                  ),
                  SizedBox(height: 10.h),
                ],

                GestureDetector(
                  onTap: () async {
                    await showRatingDialog(context, user_id);
                  },
                  child: Row(
                    children: [
                      MyText(
                        yourtext: "Rate Seller",
                        fontFamily: "Manrope",
                        textColor: MyColor.darkMode,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.bold,
                        fontStyle: FontStyle.italic,
                      ),
                      SizedBox(width: 5.w),
                      Icon(Icons.star, color: MyColor.darkMode, size: 20.sp),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
