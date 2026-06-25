import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const background = Color(0xFFFDF6EC);
  static const foreground = Color(0xFF2C1A0E);
  static const card = Color(0xFFFFF9F2);
  static const cardForeground = Color(0xFF2C1A0E);
  static const popover = Color(0xFFFFF9F2);
  static const primary = Color(0xFF7A2212);
  static const primaryForeground = Color(0xFFFDF6EC);
  static const secondary = Color(0xFFF2E4CC);
  static const secondaryForeground = Color(0xFF2C1A0E);
  static const muted = Color(0xFFEDD9B8);
  static const mutedForeground = Color(0xFF7A5C3A);
  static const accent = Color(0xFFC4721A);
  static const accentForeground = Color(0xFFFDF6EC);
  static const destructive = Color(0xFFD4183D);
  static const inputBackground = Color(0xFFF2E4CC);

  static const border = Color(0x2E7A2212);

  static const red600 = Color(0xFFDC2626);
  static const green600 = Color(0xFF16A34A);
  static const green100 = Color(0xFFDCFCE7);
  static const green700 = Color(0xFF15803D);
  static const amber100 = Color(0xFFFEF3C7);
  static const amber700 = Color(0xFFB45309);
  static const red100 = Color(0xFFFEE2E2);
  static const red700 = Color(0xFFB91C1C);
  static const white = Color(0xFFFFFFFF);
}

class AppFonts {
  static TextStyle playfair({
    double? fontSize,
    FontWeight fontWeight = FontWeight.w900,
    Color? color,
    double? height,
    double? letterSpacing,
    FontStyle? fontStyle,
  }) =>
      GoogleFonts.playfairDisplay(
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: color,
        height: height,
        letterSpacing: letterSpacing,
        fontStyle: fontStyle,
      );

  static TextStyle playfairSC({
    double? fontSize,
    FontWeight fontWeight = FontWeight.w700,
    Color? color,
    double? letterSpacing,
  }) =>
      GoogleFonts.playfairDisplaySc(
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: color,
        letterSpacing: letterSpacing,
      );

  static TextStyle lato({
    double? fontSize,
    FontWeight fontWeight = FontWeight.w400,
    Color? color,
    double? height,
    double? letterSpacing,
  }) =>
      GoogleFonts.lato(
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: color,
        height: height,
        letterSpacing: letterSpacing,
      );
}

ThemeData buildTheme() {
  return ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.background,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      primary: AppColors.primary,
      surface: AppColors.background,
    ),
    textTheme: GoogleFonts.latoTextTheme().apply(
      bodyColor: AppColors.foreground,
      displayColor: AppColors.foreground,
    ),
  );
}
