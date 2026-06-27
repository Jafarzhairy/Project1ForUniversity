import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/view/Sell.dart';
import 'package:ouron/view/Shop.dart';
import 'package:get/get.dart';

class Notefecation extends StatefulWidget {
  const Notefecation({super.key});

  @override
  State<Notefecation> createState() => _NotefecationState();
}
List type=[{"Status":"Pending","image":"assets/images/notification1.png","title":"You have a new order from John Doe."},
{"Status":"reached Order  ","image":"assets/images/notification1.png","title":"You have a new order from John Doe."},
{"Status":"Create Account","image":"assets/images/notification1.png","title":"You have a new order from John Doe."},
{"Status":"Verify Email","image":"assets/images/notification3.png","title":"Get 20% off on your next purchase!"},
{"Status":"Add Instrument","image":"assets/images/notification4.png","title":"You have received a new message from Jane."},
{"Status":"Instrument Selling ","image":"assets/images/notification6.png","title":"Don't forget the meeting tomorrow at 10 AM."},
{"Status":"Instrument Renting","image":"assets/images/notification7.png","title":"You have a new friend request from Alex."},
{"Status":"Payment Confirmation","image":"assets/images/notification9.png","title":"Your payment of \$50 has been successfully processed."},
];
class _NotefecationState extends State<Notefecation> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 60.h,
        backgroundColor: MyColor.appBarColorInDark,
        title: Text(
          "Notefecation",
          style: TextStyle(
            color: Color(0xffD4AF37),
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Icon(Icons.arrow_back, color: Color(0xffD4AF37)),
        ),
      ),
      backgroundColor: MyColor.BackGroundColorForFavpriteInDark,
      // body: ,
    );
  }
}
