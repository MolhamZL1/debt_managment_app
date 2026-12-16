import 'package:flutter/material.dart';

abstract class AppColors {
  // الألوان الأساسية المستوحاة من الشعار (زمردي / تيل مع لمسة ذهبية)
  static const Color primary = Color(0xFF0F766E); // زمردي تيل رئيسي
  static const Color primaryLight = Color(0xFF35BF8B); // أخضر زمردي فاتح
  static const Color primaryMid = Color(0xFF22A37D); // أخضر زمردي متوسط
  static const Color primaryDark = Color(0xFF015452); // تيل داكن
  static const Color accentGold = Color(0xFFD4A74A); // ذهبي دافئ من الشعار
  static const Color accentGoldLight = Color(0xFFF3D68C); // ذهبي فاتح

  // للخلفيات
  static const Color backgroundLight = Color(0xFFF5F9F7); // أبيض مائل للنعناع الفاتح
  static const Color backgroundDark = Color(0xFF0B1413); // داكن زمردي عميق
  static const Color form = Color(0xFFECF3F0); // خلفية حقول الإدخال
  static const Color border = Color(0xFFD1DFDA);

  // البطاقات
  static const Color cardLight = Color(0xFFFFFFFF);
  static const Color cardDark = Color(0xFF132220);

  // النصوص
  static const Color textDark = Color(0xFF0F1F1C); // أسود زمردي داكن
  static const Color textGrey = Color(0xFF5C6F6B); // رمادي متناسق للنصوص الثانوية

  // الحالات
  static const Color success = Color(0xFF22A37D); // أخضر زمردي (مدفوع)
  static const Color warning = Color(0xFFD4A74A); // ذهبي دافئ (تنبيه)
  static const Color error = Color(0xFFDC2626); // أحمر (دين متأخر)
}
