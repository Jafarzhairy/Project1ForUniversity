import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_navigation/src/routes/transitions_type.dart';
import 'package:ouron/view/Log_In.dart';

class Delay extends StatefulWidget {
  const Delay({super.key});

  @override
  State<Delay> createState() => _DelayState();
}

class _DelayState extends State<Delay> with TickerProviderStateMixin {
  // أنيميشن الدخول الأساسي
  late AnimationController _entryController;
  late Animation<Offset> _entryAnimation;

  // متحكم أنيميشن الزوايا
  late AnimationController _cornersController;
  late Animation<double> _topRotation; // دوران الصورة اللي فوق
  late Animation<double> _bottomRotation; // دوران الصورة اللي تحت

  @override
  void initState() {
    super.initState();

    // 1. إعداد أنيميشن الدخول الأساسي للنص واللوغو
    _entryController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );
    _entryAnimation =
        Tween<Offset>(begin: const Offset(0.0, 1.5), end: Offset.zero).animate(
          CurvedAnimation(parent: _entryController, curve: Curves.easeOutCubic),
        );
    _entryController.forward();

    // 2. إعداد متحكم الزوايا (خلينا المدة 3 ثواني للروحة، و3 للرجعة لتكون رايقة)
    _cornersController = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    );

    // 3. الصورة اللي فوق: تبلش يمين لليسار (من زاوية موجبة لسالبة)
    _topRotation = Tween<double>(begin: 0.05, end: -0.05).animate(
      CurvedAnimation(parent: _cornersController, curve: Curves.easeInOut),
    );

    // 4. الصورة اللي تحت: تبلش يسار لليمين (من زاوية سالبة لموجبة)
    _bottomRotation = Tween<double>(begin: -0.05, end: 0.05).animate(
      CurvedAnimation(parent: _cornersController, curve: Curves.easeInOut),
    );

    // السحر هون: تشغيل الأنيميشن وتفعّيل خاصية (الذهاب والإياب) لحتى يضل يعيد نفسه متعاكس
    _cornersController.repeat(reverse: true);

    delay(); // استدعاء الدالة اللي بتعمل التأخير قبل الانتقال للصفحة الرئيسية
  }

  void delay() async {
    await Future.delayed(Duration(seconds: 4), () {
      Get.offAll(
        () => Log_In(),
        transition: Transition.rightToLeft, // نوع الحركة (مثلاً ظهور تدريجي)
        duration: const Duration(seconds: 2),
      );
    }); // بعد 4 ثواني، انتقل لصفحة Log_In
  }

  @override
  void dispose() {
    _entryController.dispose();
    _cornersController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // -----------------------------------------------------------------
          // الصورة اللي فوق (دوران مرجوحة يمين لـ يسار)
          // -----------------------------------------------------------------
          Positioned(
            top: 20.h,
            left: 10.w,
            child: RotationTransition(
              turns: _topRotation,
              child: Opacity(
                opacity: 0.5, // خلينا شفافيتها 0.5 لتعطي فخامة الخلفية
                child: Container(
                  height: 150.h,
                  width: 150.w,
                  padding: EdgeInsets.all(20.r),
                  child: ClipRRect(
                    borderRadius: BorderRadius.all(Radius.circular(20.r)),
                    child: Image.asset("images/symple.png"),
                  ),
                ),
              ),
            ),
          ),

          // -----------------------------------------------------------------
          // الصورة اللي تحت (دوران مرجوحة يسار لـ يمين)
          // -----------------------------------------------------------------
          Positioned(
            bottom: 40.h,
            right: 10.w,
            child: RotationTransition(
              turns: _bottomRotation, // غيرنا لـ RotationTransition
              child: Opacity(
                opacity:
                    0.5, // ضفنالك شفافية هون كمان لتكون متناسقة مع اللي فوق
                child: Container(
                  height: 150.h,
                  width: 150.w,
                  padding: EdgeInsets.all(20.r),
                  child: ClipRRect(
                    borderRadius: BorderRadius.all(Radius.circular(20.r)),
                    child: Image.asset("images/symple.png"),
                  ),
                ),
              ),
            ),
          ),

          // -----------------------------------------------------------------
          // المحتوى الأساسي بالنص
          // -----------------------------------------------------------------
          SizedBox(
            width: double.infinity,
            child: SlideTransition(
              position: _entryAnimation,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Center(
                    child: Container(
                      padding: EdgeInsets.all(20.r),
                      height: 500.h,
                      width: 500.w,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20.r),
                        child: Image.asset(
                          "images/logo.png",
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                  Text(
                    " Welcome With SYMPHONY  ",
                    style: TextStyle(
                      fontSize: 24.sp,
                      fontWeight: FontWeight.bold,
                      fontFamily: "Manrope",
                      color: Color.fromARGB(255, 179, 155, 76),
                    ),
                  ),
                  SizedBox(height: 10.h),
                  Center(
                    child: Text(
                      "Please Read The Instructions Carefully",
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold,
                        fontFamily: "Manrope",
                        color: Color.fromARGB(255, 117, 104, 62),
                      ),
                    ),
                  ),
                  SizedBox(height: 20.h),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
