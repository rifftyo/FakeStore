import 'package:fakestore/core/styles/app_colors.dart';
import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: AppColors.paperLight,
    cardColor: AppColors.cardLight,
    colorScheme: const ColorScheme.light(
      primary: AppColors.inkSoftLight,
      secondary: AppColors.accentLight,
      surface: AppColors.paperLight,
      onSurface: AppColors.inkLight,
    ),
  );

  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.paperDark,
    cardColor: AppColors.cardDark,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.inkSoftDark,
      secondary: AppColors.accentDark,
      surface: AppColors.paperDark,
      onSurface: AppColors.inkDark,
    ),
  );
}
