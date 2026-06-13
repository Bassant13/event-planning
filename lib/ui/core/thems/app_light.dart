

import 'package:evently_final/ui/core/assets/fonts.dart';
import 'package:flutter/material.dart';

import '../assets/app_colors.dart';

ThemeData get lightTheme{
  return ThemeData(
    primaryColor: AppColors.lightPurple,
    brightness: Brightness.light,
   scaffoldBackgroundColor: AppColors.light,
   appBarTheme: AppBarTheme(
     backgroundColor: AppColors.light,
     centerTitle: true
   ),

   bottomNavigationBarTheme: BottomNavigationBarThemeData(
     backgroundColor: AppColors.lightPurple,
     selectedItemColor: AppColors.light,
   ),
   textTheme: TextTheme(
     bodyLarge: AppFonts.purpleBold20,
     bodyMedium: AppFonts.purpleMedium20,
     bodySmall: AppFonts.blackMedium16,
     labelLarge: AppFonts.lightBold24,
     labelMedium: AppFonts.whiteMedium20,
     labelSmall: AppFonts.darkGrayMedium16,
     displayLarge: AppFonts.purpleNormal22,
     displaySmall: AppFonts.lightPurpleUnderlineBoldItalic16,
     displayMedium: AppFonts.purpleMedium16,
     titleLarge: AppFonts.lightBlackBold20,
     titleMedium: AppFonts.lightMedium16,
     titleSmall: AppFonts.lightRegular14,

   )
  );
}