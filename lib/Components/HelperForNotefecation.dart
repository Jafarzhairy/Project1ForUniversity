import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:ouron/Components/BottomNavigatorBar.dart';
import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Components/button_helper.dart';
import 'package:ouron/Controller/ControllerAPI.dart';
import 'package:ouron/Controller/ControllerNotefecation.dart';
import 'package:ouron/Controller/SettingController/settingController.dart';

class Helperfornotefecation extends StatelessWidget {
  final String title;
  final String status;
  final String image;
  final String content;
  final double oldPrice;
  final double newPrice;
  final String notificationId;
  final String
  offerStatus; // 🌟 أضفنا هذا المتغير لتحديد حالة العرض (مقبول، مرفوض، إلخ)
  const Helperfornotefecation({
    super.key,
    required this.title,
    required this.status,
    required this.image,
    required this.content,
    required this.oldPrice,
    required this.newPrice,
    required this.notificationId,
    required this.offerStatus,
  });

  @override
  Widget build(BuildContext context) {
    NotificationController con = Get.put(NotificationController());
    ControllerAPI controllerAPI = Get.find<ControllerAPI>();
    return GetBuilder<SettingsController1>(
      builder: (controller) => Container(
        margin: EdgeInsets.only(left: 10.w, right: 10.w, top: 10.h),
        decoration: BoxDecoration(
          color: MyColor.colorForContainerNotefecation,
          borderRadius: BorderRadius.all(Radius.circular(10.r)),
        ),
        width: 350.w,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize:
              MainAxisSize.min, // مهم حتى يتقلص الارتفاع بناءً على المحتوى
          children: [
            // 1. العنوان
            Container(
              width: double.infinity,
              alignment: Alignment.center,
              // margin: EdgeInsets.only(left: 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    margin: EdgeInsets.only(left: 10.w, right: 10.w, top: 10.h),
                    child: Text(
                      title,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: const Color.fromARGB(
                          255,
                          12,
                          10,
                          10,
                        ), // تأكد إن هذا اللون واضح على الخلفية الغامقة
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  InkWell(
                    onTap: () {
                      con.newNotification = {'id': notificationId};
                      con.deleteNotification(notificationId);
                    },
                    child: Container(
                      margin: EdgeInsets.only(
                        left: 10.w,
                        right: 10.w,
                        top: 10.h,
                      ),
                      child: Icon(Icons.delete, color: Colors.red, size: 20.sp),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 5.h),

            // 2. المحتوى (صورة + نصوص وأزرار)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // الصورة (تظهر فقط إذا كان المسار غير فارغ)
                if (image.isNotEmpty) ...[
                  Container(
                    height: 120.h,
                    width: 100.w,
                    padding: EdgeInsets.only(
                      left: 8.0.sp,
                      right: 8.0.sp,
                      bottom: 10.0.sp,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular((10.r))),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.all(Radius.circular((10.r))),
                      child: Image.asset(image, fit: BoxFit.cover),
                    ),
                  ),
                  SizedBox(width: 10.w), // المسافة بين الصورة والنص
                ],

                // النص والأزرار (استخدمنا Expanded لتفادي مشكلة الـ Overflow)
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        margin: EdgeInsets.only(left: 10.w, right: 10.w),
                        child: Text(
                          content,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16.sp,
                          ),
                        ),
                      ),
                      SizedBox(height: 10.h),

                      // الأزرار تظهر فقط إذا كانت الحالة "order"
                      // 👈 أضفنا شرط offerStatus == 'pending' لكي تختفي الأزرار عند القبول أو الرفض
                      if ((title == "New Price Offer!" ||
                              title == "New Order!") &&
                          offerStatus == 'pending')
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            InkWell(
                              onTap: () async {
                                await controllerAPI.cancelOffer(notificationId);
                                // هنا تحط دالة الرفض لاحقاً
                              },
                              child: buttonHelper(
                                high: 30,
                                width: 100,
                                color: Colors.red,
                                text: "Reject",
                                textsize: 12.sp,
                                BorderColor: Colors.red,
                                textcolor: Colors.white,
                              ),
                            ),
                            InkWell(
                              onTap: () async {
                                // 👈 نستدعي دالة القبول فقط!
                                await controllerAPI.acceptOffer(notificationId);

                                // 🚨 انتبه: قمت بحذف await con.fetchNotifications(con.helperpage);
                                // لأن الدالة acceptOffer رح تحدث الواجهة محلياً وفوراً بدون انتظار السيرفر!
                              },
                              child: buttonHelper(
                                high: 30,
                                width: 100,
                                color: Colors.green,
                                text: "Approval",
                                textsize: 12.sp,
                                BorderColor: Colors.green,
                                textcolor: Colors.white,
                              ),
                            ),
                          ],
                        ),

                      // 👈 أضفنا نصوص بديلة تظهر إذا لم تكن الحالة pending
                      if (title == "New Price Offer!" &&
                          offerStatus == 'accepted')
                        Padding(
                          padding: EdgeInsets.only(top: 8.h),
                          child: Text(
                            "✅ تم قبول العرض",
                            style: TextStyle(
                              color: Colors.green,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                      if (title == "New Price Offer!" &&
                          offerStatus == 'rejected')
                        Padding(
                          padding: EdgeInsets.only(top: 8.h),
                          child: Text(
                            "❌ تم رفض العرض",
                            style: TextStyle(
                              color: Colors.red,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                      SizedBox(height: 10.h), // مسافة إضافية أسفل الأزرار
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
