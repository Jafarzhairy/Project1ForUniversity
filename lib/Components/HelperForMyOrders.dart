import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ouron/Components/HelperFor_EXPANDED_Order.dart';
import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Components/MyText.dart';
import 'package:ouron/Components/TimerController.dart';
import 'package:ouron/Components/button_helper.dart';

class Helperformyorders extends StatefulWidget {
  final String image;
  final String price;
  final String date;
  final int index;
  String status;
  final String timeFromBackend;

  Helperformyorders({
    super.key,
    required this.image,
    required this.price,
    required this.date,
    required this.index,
    required this.status,
    required this.timeFromBackend,
  });

  @override
  State<Helperformyorders> createState() => _HelperformyordersState();
}

List MyListForExpanded = [
  {
    "image": "images/images (1).jpg",
    "price": "320",
    "name": "Omar",
    "date": "12-1-2021",
  },
  {
    "image": "images/images (1).jpg",
    "price": "320",
    "name": "Omar",
    "date": "12-1-2021",
  },
  {
    "image": "images/images (1).jpg",
    "price": "320",
    "name": "Omar",
    "date": "12-1-2021",
  },
  {
    "image": "images/images (1).jpg",
    "price": "320",
    "name": "Omar",
    "date": "12-1-2021",
  },
  {
    "image": "images/images (1).jpg",
    "price": "320",
    "name": "Omar",
    "date": "12-1-2021",
  },
  {
    "image": "images/images (1).jpg",
    "price": "320",
    "name": "Omar",
    "date": "12-1-2021",
  },
];

class _HelperformyordersState extends State<Helperformyorders> {
  final TimerController timerController = Get.find<TimerController>();

  // 1️⃣ متغيّرات جديدة للتحكم بالتمدد
  bool isExpanded = false; // هل الكونتينر متمدد ولا لأ؟
  String selectedType = ""; // عشان نعرف هل كبس Buying ولا Renting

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

  // دالة صغيرة للتعامل مع كبسة الزر
  void toggleExpansion(String type) {
    setState(() {
      // إذا كبس على نفس الزر المفتوح، سكره. وإذا زر تاني، افتحه وغير النوع.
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
    return Container(
      decoration: BoxDecoration(
        color: (widget.status == "On Way")
            ? const Color.fromARGB(255, 54, 77, 55)
            : (widget.status == "pending")
            ? const Color.fromARGB(255, 79, 70, 45)
            : const Color.fromARGB(255, 93, 82, 82),
        borderRadius: BorderRadius.all(Radius.circular(12.sp)),
      ),
      // 2️⃣ مسحنا الـ height: 130.h عشان الكونتينر يقدر يكبر لما ينفتح
      width: 320.w,
      padding: EdgeInsets.only(bottom: 10.h), // حطينا شوية بادينج من تحت
      // 3️⃣ لفينا كل شي بـ Column عشان نقدر نحط المحتوى المتمدد تحت الـ Row الأساسي
      child: Column(
        mainAxisSize:
            MainAxisSize.min, // مهم جداً عشان ياخذ المساحة اللي بيحتاجها بس
        children: [
          // ================= [ الجزء الأساسي اللي كان عندك (Row) ] =================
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
                      child: Image.asset("images/photo.png", fit: BoxFit.cover),
                    ),
                  ),
                  SizedBox(height: 5.h),
                  Obx(() {
                    final currentTime =
                        timerController.formattedRemainingTimes[widget.index] ??
                        "";

                    if (widget.status == "On Way" &&
                        (currentTime == "00:00" || currentTime == "00:00:00")) {
                      return InkWell(
                        onTap: () {
                          setState(() {});
                          widget.status = "Finished";
                          print("تم استلام الطلب رقم ${widget.index}");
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
                        yourtext: "Order  ${widget.index}",
                        fontFamily: "Manrope",
                        fontStyle: FontStyle.normal,
                        textColor: MyColor.ColorForTextInShop,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold,
                      ),
                      if (widget.status == "On Way")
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
                      // 4️⃣ ربطنا الأزرار بدالة الـ toggle اللي بتغير حالة المتغيرات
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
                        yourtext: widget.date,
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
                        yourtext: widget.status,
                        fontFamily: "Manrope",
                        fontStyle: FontStyle.normal,
                        textColor: MyColor.ColorForTextInShop,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w300,
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),

          // ================= [ 5️⃣ الجزء المتمدد الجديد (AnimatedSize) ] =================
          AnimatedSize(
            duration: const Duration(milliseconds: 300), // سرعة الأنيميشن
            curve: Curves.easeInOut, // شكل الحركة (ناعمة)
            child: isExpanded
                ? Container(
                    height: 400,
                    width: double.infinity,
                    margin: EdgeInsets.only(top: 15.h, left: 10.w, right: 10.w),
                    padding: EdgeInsets.all(10.w),
                    decoration: BoxDecoration(
                      color:
                          Colors.black12, // لون خلفية الجزء الممتد (تقدر تغيره)
                      borderRadius: BorderRadius.circular(8.sp),
                    ),
                    // هون بتقدر تحط اللي بدك ياه بناءً على إذا كان شراء أو استئجار
                    child: ListView.separated(
                      itemBuilder: (context, index) {
                        return HelperforExpandedOrder(
                          image: MyListForExpanded[index]['image'],
                          name: MyListForExpanded[index]['name'],
                          price: double.parse(
                            MyListForExpanded[index]['price'],
                          ),
                          endDate: MyListForExpanded[index]['date'].toString(),
                        );
                      },
                      separatorBuilder: (context, index) =>
                          SizedBox(height: 10.h),
                      itemCount: MyListForExpanded.length,
                    ),
                  )
                : const SizedBox.shrink(), // إذا كان مسكر، ما بياخد أي مساحة
          ),
        ],
      ),
    );
  }
}
