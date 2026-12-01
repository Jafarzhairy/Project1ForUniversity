import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Controller/SettingController/settingController.dart';

class CustomAudioPlayerBar extends StatelessWidget {
  // قيم وهمية للعرض، في التطبيق الحقيقي تأتي هذه القيم من مشغل الصوت
  final double progress; // من 0.0 إلى 1.0 (مثل 0.33)
  final String currentTime; // مثل '04:12'
  final String totalTime; // مثل '12:45'
  final bool isPlaying; // للتحكم في الأيقونة (تشغيل/إيقاف)

  const CustomAudioPlayerBar({
    Key? key,
    required this.progress,
    required this.currentTime,
    required this.totalTime,
    required this.isPlaying,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // تعريف الألوان المستخدمة في الصورة بدقة
    const Color customPrimaryColor = Color(
      0xFFC7A142,
    ); // ذهبي/خردلي للزر والجزء الممتلئ من الشريط
    const Color customTrackColor = Color(0xFF33302E); // بني داكن لمسار الشريط
    const Color customTextColor = Color(0xFFE4DAD0); // لون نص فاتح (بيج)

    return GetBuilder<SettingsController1>(builder: (controller) => 
       Container(
        // تحديد ارتفاع الحاوية للحفاظ على التناسق
        height: 80,
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Row(
          mainAxisAlignment:
              MainAxisAlignment.center, // مركزة العناصر أفقيًا في الحاوية
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // 1. زر الإيقاف المؤقت (الزر الدائري)
            Container(
              width: 36.w, // تحديد قطر الدائرة
              height: 38.h,
              decoration: const BoxDecoration(
                color: customPrimaryColor, // لون خلفية الدائرة
                shape: BoxShape.circle, // جعل الشكل دائري
              ),
              child: Center(
                child: Icon(
                  isPlaying
                      ? Icons.pause
                      : Icons.play_arrow, // تغيير الأيقونة بناءً على حالة التشغيل
                  color: Colors.black, // لون الأيقونة
                  size: 24, // حجم الأيقونة
                ),
              ),
            ),
      
            SizedBox(width: 16.0.w), // مسافة فاصلة بين الزر والشريط
            // 2. شريط التقدم (مع أطراف مستديرة)
            Expanded(
              // يجعل الشريط يملأ المساحة المتبقية
              child: ClipRRect(
                borderRadius: BorderRadius.circular(
                  10.0,
                ), // زوايا مستديرة لمظهر ناعم
                child: LinearProgressIndicator(
                  value: progress, // القيمة المتغيرة للتقدم (0.0 إلى 1.0)
                  backgroundColor: customTrackColor, // لون مسار الشريط
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    customPrimaryColor,
                  ), // لون التقدم الممتلئ
                  minHeight: 6.0.h, // ارتفاع الشريط
                ),
              ),
            ),
      
            SizedBox(width: 16.0.w), // مسافة فاصلة بين الشريط والنص
            // 3. نص الوقت
            Text(
              '$currentTime / $totalTime', // تنسيق الوقت
              style: TextStyle(
                color: MyColor.ThirdTextColor, // لون النص
                fontSize: 12, // حجم الخط
                fontWeight: FontWeight.normal,
                // استخدام خط 'monospace' يضمن ثبات عرض الأرقام، مما يبدو أفضل في عرض الوقت
                fontFamily: 'Manrope',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
