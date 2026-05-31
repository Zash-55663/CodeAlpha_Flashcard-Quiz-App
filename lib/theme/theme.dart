import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Color palette — deep navy + warm cream + vivid coral accent
  static const Color primary = Color(0xFF1B2B4B);      // Deep navy
  static const Color secondary = Color(0xFF2D4A7A);    // Mid navy
  static const Color accent = Color(0xFFE8523A);       // Coral red
  static const Color accentSoft = Color(0xFFF4856E);   // Soft coral
  static const Color surface = Color(0xFFF7F3ED);      // Warm cream
  static const Color surfaceCard = Color(0xFFFFFFFF);  // White
  static const Color textDark = Color(0xFF1B2B4B);     // Navy text
  static const Color textMid = Color(0xFF4A5568);      // Mid gray
  static const Color textLight = Color(0xFF718096);    // Light gray
  static const Color success = Color(0xFF38A169);      // Green
  static const Color categoryBg = Color(0xFFEBF0FA);   // Light blue bg

  static ThemeData get theme => ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: surface,
        colorScheme: ColorScheme.fromSeed(
          seedColor: primary,
          primary: primary,
          secondary: accent,
          surface: surface,
        ),
        textTheme: GoogleFonts.playfairDisplayTextTheme().copyWith(
          bodyLarge: GoogleFonts.lato(
            color: textDark,
            fontSize: 16,
            fontWeight: FontWeight.w400,
          ),
          bodyMedium: GoogleFonts.lato(
            color: textMid,
            fontSize: 14,
          ),
          bodySmall: GoogleFonts.lato(
            color: textLight,
            fontSize: 12,
          ),
          titleLarge: GoogleFonts.playfairDisplay(
            color: textDark,
            fontSize: 24,
            fontWeight: FontWeight.w700,
          ),
          titleMedium: GoogleFonts.playfairDisplay(
            color: textDark,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
          headlineLarge: GoogleFonts.playfairDisplay(
            color: textDark,
            fontSize: 32,
            fontWeight: FontWeight.w700,
          ),
          labelLarge: GoogleFonts.lato(
            color: textDark,
            fontSize: 14,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.5,
          ),
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: primary,
          foregroundColor: Colors.white,
          elevation: 0,
          centerTitle: false,
          titleTextStyle: GoogleFonts.playfairDisplay(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.w700,
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: accent,
            foregroundColor: Colors.white,
            elevation: 0,
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            textStyle: GoogleFonts.lato(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.3,
            ),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: primary,
            side: const BorderSide(color: primary, width: 1.5),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            textStyle: GoogleFonts.lato(
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: primary, width: 2),
          ),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          labelStyle: GoogleFonts.lato(color: textMid),
          hintStyle: GoogleFonts.lato(color: textLight),
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: accent,
          foregroundColor: Colors.white,
          elevation: 4,
        ),
      );

  static const Map<String, Color> categoryColors = {
    'Biology': Color(0xFF38A169),
    'Physics': Color(0xFF3182CE),
    'Mathematics': Color(0xFF805AD5),
    'Literature': Color(0xFFDD6B20),
    'History': Color(0xFF744210),
    'Chemistry': Color(0xFFE53E3E),
    'Geography': Color(0xFF2C7A7B),
    'General': Color(0xFF4A5568),
  };

  static Color getCategoryColor(String category) {
    return categoryColors[category] ?? const Color(0xFF4A5568);
  }
}
