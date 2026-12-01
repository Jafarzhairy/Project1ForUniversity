import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ouron/Components/HelperForNotefecation.dart';
import 'package:ouron/Components/MyColor.dart';
// import 'package:ouron/Components/button_helper.dart'; // إذا ما بتلزم احذفها
import 'package:ouron/Controller/ControllerNotefecation.dart';
import 'package:ouron/Controller/SettingController/settingController.dart';

class Notefecation extends StatelessWidget {
  Notefecation({super.key});

  // 🌟 2. استخدمنا Get.find لأن الكونترولر تم إنشاؤه وصار دائم بالخلفية
  final NotificationController notifCtrl = Get.find<NotificationController>();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SettingsController1>(builder: (controller) => 
       Scaffold(
        appBar: AppBar(
          toolbarHeight: 60.h,
          backgroundColor: MyColor.appBarColor,
          title: Text(
            "44".tr,
            style: TextStyle(
              color: Color(0xffD4AF37),
              fontWeight: FontWeight.bold,
            ),
          ),
          leading: IconButton(
            onPressed: () {
              Get.back();
            },
            icon: const Icon(Icons.arrow_back, color: Color(0xffD4AF37)),
          ),
        ),
        backgroundColor: MyColor.BackGroundColorForFavprite,
        body: Container(
          color: MyColor.BackGroundColorForFavprite,
          child: Obx(() {
            if (notifCtrl.isInitialLoading.value) {
              return const Center(
                child: CircularProgressIndicator(color: Color(0xffD4AF37)),
              );
            }
      
            if (notifCtrl.notificationsList.isEmpty) {
              return Center(
                child: Text(
                  "No Notifications yet",
                  style: TextStyle(color: Colors.white, fontSize: 16.sp),
                ),
              );
            }
      
            return ListView.separated(
              controller: notifCtrl.scrollController,
              itemCount: notifCtrl.notificationsList.length + 1,
              separatorBuilder: (context, index) => SizedBox(height: 15.h),
              itemBuilder: (context, index) {
                if (index == notifCtrl.notificationsList.length) {
                  return notifCtrl.isLoadMore.value
                      ? Padding(
                          padding: EdgeInsets.all(16.r),
                          child: const Center(
                            child: CircularProgressIndicator(
                              color: Color(0xffD4AF37),
                            ),
                          ),
                        )
                      : SizedBox(height: 20.h);
                }
      
                var currentNotif = notifCtrl.notificationsList[index];
      
             return Helperfornotefecation(
                  title: currentNotif["title"] ?? "Notification",
                  status: currentNotif["type"] ?? "normal",
                  image: "",
                  content: currentNotif["body"] ?? "",
                  oldPrice: 0.0,
                  newPrice: 0.0,
                  
                  // 🌟 السحر هون: مررنا الـ id الحقيقي تبع الإشعار مو الـ transaction_id
                  notificationId: currentNotif["id"] != null
                      ? currentNotif["id"].toString()
                      : "",
                      
                  offerStatus: currentNotif["offer_status"] ?? "pending",
                );
              },
            );
          }),
        ),
      ),
    );
  }
}
