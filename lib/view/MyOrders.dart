import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ouron/Components/HelperForMyOrders.dart';
import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Components/MyText.dart';
import 'package:ouron/Components/TimerController.dart';
import 'package:ouron/Controller/OrdersController.dart';
import 'package:ouron/Controller/SettingController/settingController.dart'; // 🌟 تأكد من مسار الكنترولر

class MyOrders extends StatefulWidget {
  const MyOrders({super.key});

  @override
  State<MyOrders> createState() => _MyOrdersState();
}

class _MyOrdersState extends State<MyOrders> {
  // 🌟 استدعاء الـ Controllers
  final TimerController timerController = Get.put(
    TimerController(),
    permanent: true,
  );
  final OrdersController ordersController = Get.put(OrdersController());

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SettingsController1>(builder: (controller) => 
      Scaffold(
        appBar: AppBar(
          iconTheme: const IconThemeData(size: 32, color: Color(0xffD4AF37)),
          backgroundColor: MyColor.appBarColor,
          flexibleSpace: Container(
            margin: EdgeInsets.only(top: 20.h),
            child: ListTile(
              title: Center(
                child: MyText(
                  yourtext: "My Orders",
                  fontFamily: "EB Garamond",
                  fontStyle: FontStyle.normal,
                  textColor: const Color(0xffD4AF37),
                  fontSize: 32.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
        body: Container(
          margin: EdgeInsets.only(
            left: 24.w,
            top: 20.h,
            right: 25.w,
            bottom: 20.h,
          ),
          // 🌟 ربطنا الواجهة بالـ API هون
          child: GetBuilder<OrdersController>(
            builder: (controller) {
              if (controller.isLoading) {
                return const Center(
                  child: CircularProgressIndicator(color: Color(0xffD4AF37)),
                );
              }
              if (controller.ordersList.isEmpty) {
                return const Center(
                  child: Text(
                    "No Orders Found",
                    style: TextStyle(color: Colors.white),
                  ),
                );
              }
      
              return ListView.separated(
                separatorBuilder: (context, index) => Container(height: 30.h),
                itemCount: controller.ordersList.length,
                itemBuilder: (context, index) {
                  var order = controller.ordersList[index];
      
                  // 🌟 سحب بيانات الشراء أو الاستئجار الفرعية
                  List buyList = order['sales'] != null
                      ? order['sales']['items']
                      : [];
                  List rentList = order['rentals'] != null
                      ? order['rentals']['items']
                      : [];
      
                  // تحديد نوع ومعرف הـ Transfer للـ API
                  // String transferType = order['sales'] != null ? 'sale' : 'rent';
                  // int transferId = order['sales'] != null
                  //     ? order['sales']['order_id']
                  //     : (order['rentals'] != null ? order['rentals']['rental_id'] : 0);
      
                  // 🌟 جلب أول صورة لعرضها برا (أو صورة افتراضية)
                  String displayImage = "images/photo.png";
                  if (buyList.isNotEmpty && buyList[0]['product_image'] != null) {
                    displayImage = buyList[0]['product_image'];
                  } else if (rentList.isNotEmpty &&
                      rentList[0]['product_image'] != null) {
                    displayImage = rentList[0]['product_image'];
                  }
      
                  // ✅ الكود الصحيح داخل الـ itemBuilder
                  return Helperformyorders(
                    key: ValueKey(
                      "${order["transaction_id"]}_${order["transfer_status"]}",
                    ),
                    index: index,
                    date: order["date"],
                    image: displayImage,
                    price: order["grand_total"].toString(),
                    status: order["transfer_status"],
                    timeFromBackend: order["remaining_time"] ?? "00:00:00",
                    buyItems: buyList,
                    rentItems: rentList,
      
                    // 🌟 التعديل هنا: تمرير المعرف الشامل للسلة
                    transactionId: order["transaction_id"],
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
