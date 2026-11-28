import 'package:flutter/material.dart';

 // Apptheme colors
class AppColors {
  static const Color primary = Color(0xFF6C3CE0);
  static const Color primaryDark = Color(0xFF4A22A8);
  static const Color background = Color(0xFFF5F2FF);
  static const Color card = Colors.white;
  static const Color textDark = Color(0xFF2D2A3E);
  static const Color textLight = Color(0xFF8A86A0);
}

// whole app theme (design) control from here
class AppTheme {
  static ThemeData get theme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.background,

      // Colors base
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        primary: AppColors.primary,
      ),

      // every screen app bar remins same
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white, // title and icons color
        centerTitle: true,
        elevation: 0,
      ),

      // every ElevatedButton have same
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
      ),

      // Text default color
      textTheme: const TextTheme(
        bodyMedium: TextStyle(color: AppColors.textDark),
      ),
    );
  }
}