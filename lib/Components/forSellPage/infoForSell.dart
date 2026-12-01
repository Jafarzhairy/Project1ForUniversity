import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Components/MyText.dart';
import 'package:ouron/Controller/ControllerAPI.dart';

class Infoforsell extends StatefulWidget {
  const Infoforsell({super.key});

  @override
  State<Infoforsell> createState() => _InfoforsellState();
}

class _InfoforsellState extends State<Infoforsell> {
  ControllerAPI controllerAPI = Get.find<ControllerAPI>();
  // String dateOFStarting = "12/12/2020";

  @override
  @override
  Widget build(BuildContext context) {
    return GetBuilder<ControllerAPI>(
      builder: (controller) {
        // 🌟 1. هل ما زلنا ننتظر رد السيرفر؟
        if (controller.isLoadingSellerInfo) {
          return SizedBox(
            height: 125.h,
            child: const Center(
              child: CircularProgressIndicator(color: Color(0xffD4AF37)),
            ),
          );
        }

        // 🌟 2. السيرفر رد، بس الداتا فاضية (بائع جديد)
        if (controller.infoSeller1.isEmpty) {
          return SizedBox(
            height: 125.h,
            child: Center(
              child: MyText(
                yourtext: "No Stats Available Yet", // رسالة بديلة
                fontFamily: "Manrope",
                textColor: Colors.grey,
                fontSize: 16.sp,
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.normal,
              ),
            ),
          );
        }

        // 🌟 3. السيرفر رد والداتا موجودة، نرسمها بشكل طبيعي
        return Row(
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(16.r)),
              ),
              height: 110.h,
              width: 89.w,
              child: ClipRRect(
                borderRadius: BorderRadius.all(Radius.circular(16.r)),
                child:
                    (controller.infoSeller1[0]['image'] != null &&
                        controller.infoSeller1[0]['image']
                            .toString()
                            .isNotEmpty)
                    ? Image.network(
                        controller.infoSeller1[0]['image'],
                        fit: BoxFit.cover,
                      )
                    : Image.asset("images/images123.png", fit: BoxFit.cover),
              ),
            ),
            Container(
              height: 125.h,
              width: 170.w,
              margin: EdgeInsets.only(left: 24.w, right: 24.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MyText(
                    yourtext: "12".tr,
                    fontFamily: "Manrope",
                    fontStyle: FontStyle.normal,
                    textColor: const Color(0xffD4AF37),
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                  ),
                  MyText(
                    yourtext:
                        controller.infoSeller1[0]['level']?.toString() ??
                        "New", // 🌟 حماية من الـ null
                    fontFamily: "Manrope",
                    fontStyle: FontStyle.normal,
                    textColor: MyColor.colorForTextInSell,
                    fontSize: 24.sp,
                    fontWeight: FontWeight.bold,
                  ),
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: "13".tr,
                          style: TextStyle(
                            color: const Color(0xff605850),
                            fontSize: 14.sp,
                            fontFamily: "Manrope",
                          ),
                        ),
                        TextSpan(
                          text: controller.infoSeller1[0]['join_date']
                              ?.toString(), // 🌟 حماية من الـ null
                          style: TextStyle(
                            color: const Color(0xff605850),
                            fontSize: 14.sp,
                            fontWeight: FontWeight.normal,
                            fontFamily: "Manrope",
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
