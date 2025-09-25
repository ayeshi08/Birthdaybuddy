import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'app_text_style.dart';
import 'head_color.dart';

class HeadThemes {
  static final ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: Colors.white,
    primaryColor: HeadColor.primary,
    appBarTheme: AppBarTheme(
      backgroundColor: HeadColor.secondary,
      foregroundColor: Colors.white,
      systemOverlayStyle: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
    ),
    textTheme: const TextTheme(
      headlineLarge: AppTextStyle.headingLarge,
      headlineMedium: AppTextStyle.headingMedium,
      bodyLarge: AppTextStyle.bodyText,
      bodyMedium: AppTextStyle.bodyTextLight,
      labelSmall: AppTextStyle.caption,
    ),
    fontFamily: AppTextStyle.fontFamily,
  );

  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: Color(0xFF121212), // ✅ Static color for dark mode
    primaryColor: HeadColor.primary,
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.black,
      foregroundColor: Colors.white,
      systemOverlayStyle: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
    ),
    textTheme: const TextTheme(
      headlineLarge: AppTextStyle.headingLarge,
      headlineMedium: AppTextStyle.headingMedium,
      bodyLarge: AppTextStyle.bodyText,
      bodyMedium: AppTextStyle.bodyTextLight,
      labelSmall: AppTextStyle.caption,
    ),
    fontFamily: AppTextStyle.fontFamily,
  );
}
