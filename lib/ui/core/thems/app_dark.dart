

import 'package:flutter/material.dart';

import '../assets/app_colors.dart';
import '../assets/fonts.dart';

ThemeData get darkTheme{
  return ThemeData(
    primaryColor: AppColors.lightPurple,
    scaffoldBackgroundColor: AppColors.dark,
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.dark,
        centerTitle: true

      ),
      brightness: Brightness.dark,
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
          backgroundColor: AppColors.lightPurple,
          selectedItemColor: AppColors.offWhite,
      ),
      textTheme: TextTheme(
          bodyLarge: AppFonts.purpleBold20,
          bodyMedium: AppFonts.purpleMedium20,
          bodySmall: AppFonts.offWhiteMedium16,
          labelLarge: AppFonts.offWhiteBold24,
          labelMedium: AppFonts.whiteMedium20,
          labelSmall: AppFonts.offWhiteMedium16,
          displayLarge: AppFonts.purpleNormal22,
          displaySmall: AppFonts.lightPurpleUnderlineBoldItalic16,
          displayMedium: AppFonts.purpleMedium16,
          titleLarge: AppFonts.offWhiteBold20,
          titleMedium: AppFonts.offWhiteMedium16,
          titleSmall: AppFonts.offWhiteRegular14,


      )
  );
}