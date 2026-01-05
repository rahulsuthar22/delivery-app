import 'package:flutter/material.dart';

class AppColors {
  // Dark Theme Colors
  static const Color scaffoldBackground = Color(0xFF0F0F0F);
  static const Color surface = Color(0xFF1A1A1A);
  static const Color cardBackground = Color(0xFF242424);

  // Primary / Brand Colors
  static const Color primary = Color(0xFFFF3366); // Premium Pinkish Red
  static const Color secondary = Color(0xFF00C853); // Success Green

  // Text Colors
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFAAAAAA);
  static const Color textHint = Color(0xFF666666);

  // Accents
  static const Color gold = Color(0xFFFFD700);
  static const Color silver = Color(0xFFC0C0C0);
  static const Color bronze = Color(0xFFCD7F32);

  // Status Colors
  static const Color success = Color(0xFF00C853);
  static const Color error = Color(0xFFE53935);
  static const Color warning = Color(0xFFFFB300);
  static const Color info = Color(0xFF1E88E5);

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFFFF3366), Color(0xFFFF6B6B)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
