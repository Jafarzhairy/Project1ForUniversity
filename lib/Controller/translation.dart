import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:get/route_manager.dart';

class translation implements Translations {
  @override
  Map<String, Map<String, String>> get keys => {
    'en': {
      'ALL': 'All',
      'OUDS': 'OUDS',
      'PIANOS': 'PIANOS',
      'email': 'Email',
      'GUITARS': 'GUITARS',
      'VIOLINS': 'VIOLINS',
      'Drums': 'Drums',
      'RENT': 'RENT',
      'LEARN': 'LEARN',
      'Add': 'Add',
      'FAVORITE': 'FAVORITE',
      'Sell': 'Buy',
    },
    'ar': {
      'ALL': 'الكل',
      'OUDS': 'العود',
      'PIANOS': 'البيانو',

      'GUITARS': 'الجيتار',
      'VIOLINS': 'الكمان',
      'Drums': 'الطبل',
      'RENT': 'أجار',
      'LEARN': 'تعلم',
      'Add': 'إضافة',
      'FAVORITE': 'المفضلة',
      'Sell': 'شراء',
    },
  };
}
