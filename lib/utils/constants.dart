// lib/utils/constants.dart
import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF6C63FF);
  static const Color accent = Color(0xFF00D9C0);
  static const Color steps = Color(0xFF4CAF50);
  static const Color calories = Color(0xFFFF5252);
  static const Color water = Color(0xFF2196F3);

  // TEXT: BLACK EVERYWHERE
  static const Color textMain = Colors.black87;
  static const Color textSecondary = Colors.black54;
  static const Color textLight = Colors.black45;
}

class AppTextStyles {
  static const TextStyle title = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    color: AppColors.textMain,
  );
  static const TextStyle label = TextStyle(fontSize: 16, color: AppColors.textSecondary);
  static const TextStyle value = TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: AppColors.textMain);
}