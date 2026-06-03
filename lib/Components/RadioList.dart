import 'package:flutter/material.dart';

// حولناه لـ StatelessWidget لأنه مجرد شكل، والتحديث رح يصير من الأب
class Radiolist extends StatelessWidget {
  final int number; // قيمة الزر (1 أو 2)
  final int groupValue; // القيمة المحددة حالياً
  final ValueChanged<int?> onChanged; // 🌟 هاد هو "جهاز التواصل" مع الأب

  const Radiolist({
    super.key,
    required this.number,
    required this.groupValue,
    required this.onChanged, // طلبنا الدالة كشرط أساسي
  });

  @override
  Widget build(BuildContext context) {
    return Radio<int>(
      activeColor: const Color(0xffD4AF37),
      value: number,
      groupValue: groupValue,
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      visualDensity: const VisualDensity(
        horizontal: VisualDensity.minimumDensity,
        vertical: VisualDensity.minimumDensity,
      ),
      // 🌟 لما المستخدم يكبس، بنشغل الدالة اللي إجت من الأب
      onChanged: onChanged, 
    );
  }
}