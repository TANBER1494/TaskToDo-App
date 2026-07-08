import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // لون الهوية الأساسي (يستخدم في كلا الوضعين)
  static const Color primary = Color(0xFF0A76BC);
static const Color primaryDark = Color(0xFF073A6A);
  // ==============================
  // ألوان الوضع الفاتح (Light Mode)
  // ==============================
  static const Color lightBackground = Color(0xFFF5F7FA);
  static const Color lightCard = Colors.white;
  static const Color lightTextPrimary = Color(0xFF1E1E1E);
  static const Color lightTextSecondary = Colors.black54;

  // ==============================
  // ألوان الوضع الداكن (Dark Mode)
  // ==============================
  static const Color darkBackground = Color(0xFF121212); 
  static const Color darkCard = Color(0xFF1E1E1E); 
  static const Color darkTextPrimary = Colors.white;
  static const Color darkTextSecondary = Colors.white70;
}