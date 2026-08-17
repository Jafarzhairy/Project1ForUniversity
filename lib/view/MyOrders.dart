import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:ouron/Components/HelperForMyOrders.dart';
import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Components/MyText.dart';
import 'package:ouron/Components/TimerController.dart';
import 'package:ouron/Components/listViewforTyoesMusic.dart';

class MyOrders extends StatefulWidget {
  const MyOrders({super.key});

  @override
  State<MyOrders> createState() => _MyOrdersState();
}

List MyListForInstr = [
  {
    "image": "images/images (1).jpg",
    "date": "12-1-2021",
    "price": "320",
    "status": "pending",
  },
  {
    "image": "images/images (1).jpg",
    "date": "12-1-2021",
    "price": "320",
    "status": "On Way",
  },
  {
    "image": "images/images (1).jpg",
    "date": "12-1-2021",
    "price": "320",
    "status": "Finished",
  },
  {
    "image": "images/images (1).jpg",
    "date": "12-1-2021",
    "price": "320",
    "status": "pending",
  },
   {
    "image": "images/images (1).jpg",
    "date": "12-1-2021",
    "price": "320",
    "status": "pending",
  },
];

class _MyOrdersState extends State<MyOrders> {
  final TimerController timerController = Get.put(
    TimerController(),
    permanent: true,
  );
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: const IconThemeData(
          size: 32,
          color: Color(0xffD4AF37), // حطيتلك لونك الذهبي، فيك تحطه Colors.white
        ),
        backgroundColor: MyColor.appBarColor  ,
        flexibleSpace: Container(
          margin: EdgeInsets.only(top: 20.h),
          child: ListTile(
            title: Center(
              child: MyText(
                yourtext: "My Orders",
                fontFamily: "EB Garamond",
                fontStyle: FontStyle.normal,
                textColor: Color(0xffD4AF37),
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
        child: ListView.separated(
          separatorBuilder: (context, index) => Container(height: 30.h),
          itemCount: MyListForInstr.length,
          itemBuilder: (context, index) {
            return Helperformyorders(
              date: MyListForInstr[index]["date"],
              image: MyListForInstr[index]["image"],
              price: MyListForInstr[index]["price"],
              status: MyListForInstr[index]["status"],

              index: ++index,
              timeFromBackend: '00:00:10',
            );
          },
        ),
      ),
    );
  }
}
