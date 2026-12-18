import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,

    scaffoldBackgroundColor: AppColors.bgColor,

    colorScheme: const ColorScheme.light(
      primary: AppColors.darkGreen,
      secondary: AppColors.lightGreen,
      surface: AppColors.bgColor,
      onPrimary: AppColors.bgColor,
      onSecondary: AppColors.txtColor,
      onSurface: AppColors.txtColor,
    ),

    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.bgColor,
      foregroundColor: AppColors.txtColor,
      elevation: 0,
      centerTitle: true,
    ),

    textTheme: const TextTheme(
      headlineLarge: TextStyle(
        color: AppColors.txtColor,
        fontWeight: FontWeight.bold,
      ),
      headlineMedium: TextStyle(
        color: AppColors.txtColor,
        fontWeight: FontWeight.w600,
      ),
      bodyLarge: TextStyle(
        color: AppColors.txtColor,
      ),
      bodyMedium: TextStyle(
        color: AppColors.txtColor,
      ),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.darkGreen,
        foregroundColor: AppColors.bgColor,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.bgColor,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(
          color: AppColors.darkGreen,
          width: 1.5,
        ),
      ),
    ),

    iconTheme: const IconThemeData(
      color: AppColors.darkGreen,
    ),

    dividerColor: Colors.grey.shade300,
    textButtonTheme: TextButtonThemeData(
      style: ButtonStyle(
        textStyle: WidgetStateProperty.all(TextStyle(color: AppColors.bgColor))
      )
    )
  );
}