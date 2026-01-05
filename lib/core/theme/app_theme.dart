import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';

class AppTheme {
  static ThemeData get darkTheme {
    return FlexThemeData.dark(
      colors: const FlexSchemeColor(
        primary: AppColors.primary,
        primaryContainer: Color(0xFF330011),
        secondary: AppColors.secondary,
        secondaryContainer: Color(0xFF002211),
        tertiary: AppColors.info,
        tertiaryContainer: Color(0xFF001133),
        appBarColor: Color(0xFF001133),
        error: AppColors.error,
      ),
      surface: AppColors.scaffoldBackground,
      scaffoldBackground: AppColors.scaffoldBackground,
      subThemesData: const FlexSubThemesData(
        interactionEffects: true,
        tintedDisabledControls: true,
        useMaterial3Typography: true,
        inputDecoratorBorderType: FlexInputBorderType.outline,
        inputDecoratorRadius: 12.0,
        inputDecoratorUnfocusedHasBorder: false,
        inputDecoratorFocusedHasBorder: true,
        cardRadius: 16.0,
        bottomNavigationBarElevation: 8.0,
        bottomNavigationBarOpacity: 0.95,
        navigationBarSelectedLabelSchemeColor: SchemeColor.primary,
        navigationBarUnselectedLabelSchemeColor: SchemeColor.onSurface,
        navigationBarSelectedIconSchemeColor: SchemeColor.primary,
        navigationBarUnselectedIconSchemeColor: SchemeColor.onSurface,
      ),
      visualDensity: VisualDensity.adaptivePlatformDensity,
      useMaterial3: true,
      fontFamily: GoogleFonts.outfit().fontFamily,
    ).copyWith(
      cardTheme: const CardThemeData(
        color: AppColors.cardBackground,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(16)),
        ),
      ),
    );
  }

  static ThemeData get lightTheme {
    // Basic light theme if needed, but the user wants dark-first.
    return FlexThemeData.light(
      scheme: FlexScheme.materialBaseline,
      useMaterial3: true,
      fontFamily: GoogleFonts.outfit().fontFamily,
    );
  }
}
