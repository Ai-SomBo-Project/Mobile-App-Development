import 'package:flutter/material.dart';

class AppColors {
  static const primary = Color(0xFFFF4500);
  static const action = Color(0xFFC43B0A);
  static const background = Color(0xFFF5F6F8);
  static const cardBg = Colors.white;
  static const textDark = Color(0xFF1A1A1A);
  static const textGrey = Color(0xFF757575);
  static const success = Color(0xFF2E7D32);
  static const warning = Color(0xFFF57C00);
  static const error = Color(0xFFD32F2F);
  static const divider = Color(0xFFE0E0E0);
}

class AppTheme {
  static final ThemeData theme = ThemeData(
    colorScheme: ColorScheme.fromSeed(seedColor: AppColors.action).copyWith(
      primary: AppColors.action,
      onPrimary: Colors.white,
      secondary: AppColors.action,
      onSecondary: Colors.white,
      error: AppColors.error,
    ),
    scaffoldBackgroundColor: AppColors.background,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.primary,
      foregroundColor: Colors.white,
      centerTitle: true,
      titleTextStyle: TextStyle(
        color: Colors.white,
        fontSize: 22,
        fontWeight: FontWeight.bold,
      ),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: AppColors.action,
      foregroundColor: Colors.white,
      shape: CircleBorder(),
    ),
  );
}
