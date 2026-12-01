import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ouron/Components/MyInfoInSellPage.dart';
import 'package:ouron/Controller/ControllerAPI.dart';
import 'package:ouron/Controller/SettingController/settingController.dart';

class Forlistviewinfo extends StatefulWidget {
  const Forlistviewinfo({super.key});

  @override
  State<Forlistviewinfo> createState() => _ForlistviewinfoState();
}

// 🌟 شلنا مفتاح الـ "number" لأننا رح نجيب الرقم من الـ API مباشرة
List sellOrder = [
  {
    "icon": Icon(Icons.request_page, color: Color(0xffD4AF37)),
    "description": "Wallet",
  },
   {
    "icon": Icon(Icons.paid_sharp, color: Color(0xffD4AF37)),
    "description": "Financial returns",
  },
  {
    "icon": Icon(Icons.receipt_long_outlined, color: Color(0xffD4AF37)),
    "description": "Rent Requests",
  },
  {
    "icon": Icon(Icons.store_mall_directory_rounded, color: Color(0xffD4AF37)),
    "description": "Sell Requests",
  },
 
];

class _ForlistviewinfoState extends State<Forlistviewinfo> {
  @override
  Widget build(BuildContext context) {
    return GetBuilder<ControllerAPI>(
      builder: (controller) {
        // 🌟 1. حماية: نعرض تحميل إذا لسا عم يجيب الداتا
        if (controller.isLoadingSellerInfo) {
          return GetBuilder<SettingsController1>(
            builder: (controller) => SizedBox(
              height: 450.h,
              child: const Center(
                child: CircularProgressIndicator(color: Color(0xffD4AF37)),
              ),
            ),
          );
        }

        // 🌟 2. حماية: إذا المصفوفة فاضية أو الـ numbers مو موجودة
        if (controller.infoSeller1.isEmpty ||
            controller.infoSeller1[0]['numbers'] == null) {
          return SizedBox(
            height: 450.h,
            child: const Center(
              child: Text(
                "No Stats Available",
                style: TextStyle(color: Colors.grey),
              ),
            ),
          );
        }

        // 🌟 3. استخراج مصفوفة الأرقام اللي إجت من السيرفر [5.88, 0, 1]
        List<dynamic> numbersFromApi = controller.infoSeller1[0]['numbers'];

        return SizedBox(
          height: 550.h,
          width: 342.w,
          child: ListView.separated(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: false,
            separatorBuilder: (context, index) => Container(height: 20.h),
            itemCount: sellOrder.length,
            itemBuilder: (context, index) {
              return Myinfoinsellpage(
                index: index,
                icon: sellOrder[index]["icon"],
                description: sellOrder[index]["description"].toString().tr,
                // 🌟 4. الربط السحري: كل صف بياخد رقمه حسب الـ Index!
                number: numbersFromApi[index].toString(),
              );
            },
          ),
        );
      },
    );
  }
}
