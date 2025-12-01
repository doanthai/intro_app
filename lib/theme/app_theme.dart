import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class BrandColors {
  static const Color flame = Color(0xFFE04F36);
  static const Color deepNavy = Color(0xFF0A1A33);
  static const Color gold = Color(0xFFF7B032);
  static const Color teal = Color(0xFF2F6F6B);
  static const Color sand = Color(0xFFF9F4EE);
}

class AppTheme {
  static ThemeData build() {
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: BrandColors.flame,
        primary: BrandColors.flame,
        secondary: BrandColors.gold,
        tertiary: BrandColors.teal,
        background: BrandColors.sand,
      ),
      textTheme: GoogleFonts.montserratTextTheme(),
    );

    return base.copyWith(
      scaffoldBackgroundColor: BrandColors.sand,
      appBarTheme: AppBarTheme(
        backgroundColor: BrandColors.sand,
        foregroundColor: BrandColors.deepNavy,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: GoogleFonts.montserrat(
          color: BrandColors.deepNavy,
          fontWeight: FontWeight.w700,
          fontSize: 18,
        ),
      ),
      chipTheme: base.chipTheme.copyWith(
        backgroundColor: BrandColors.gold.withOpacity(0.15),
        labelStyle: TextStyle(
          color: BrandColors.deepNavy,
          fontWeight: FontWeight.w600,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: BrandColors.flame,
          foregroundColor: Colors.white,
          textStyle: const TextStyle(
            fontWeight: FontWeight.w700,
            letterSpacing: 0.3,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(32),
          ),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: Colors.white,
        elevation: 12,
        surfaceTintColor: Colors.white,
        indicatorColor: BrandColors.flame.withOpacity(0.12),
        labelTextStyle: WidgetStateProperty.all(
          const TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      cardTheme: CardThemeData(
        color: Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      ),
    );
  }
}
