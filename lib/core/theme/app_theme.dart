import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart'; // Uncomment after adding package

class AppTheme {
  // 1. Define Your Brand Colors (The "Premium" Palette)
  static const Color primaryBlue = Color(
    0xFF1D4ED8,
  ); // Trustworthy, bold blue (like Facebook/Twitter)
  static const Color accentNeon = Color(
    0xFF00FF87,
  ); // High-tech vibrant green for active states
  static const Color alertRed = Color(
    0xFFFF2A5F,
  ); // Sharp, modern red (Foodpanda-ish) for snatch alerts

  static const Color backgroundLight = Color(
    0xFFF8FAFC,
  ); // Off-white, easier on eyes than pure white
  static const Color surfaceLight = Colors.white; // For cards and bottom sheets

  static const Color backgroundDark = Color(
    0xFF0F172A,
  ); // Deep slate black (very premium)
  static const Color surfaceDark = Color(0xFF1E293B);

  // 2. Light Theme Definition
  static ThemeData get lightTheme {
    return ThemeData(
      brightness: Brightness.light,
      primaryColor: primaryBlue,
      scaffoldBackgroundColor: backgroundLight,

      // textTheme: GoogleFonts.interTextTheme(ThemeData.light().textTheme),
      colorScheme: const ColorScheme.light(
        primary: primaryBlue,
        secondary: accentNeon,
        error: alertRed,
        background: backgroundLight,
        surface: surfaceLight,
      ),

      // Premium Button Styling (Like Uber/Twitter)
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryBlue,
          foregroundColor: Colors.white,
          elevation: 0, // Flat design is more modern
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12), // Smooth, modern corners
          ),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),

      // Clean Text Fields (For Login/PIN screens)
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surfaceLight,
        contentPadding: const EdgeInsets.all(16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: primaryBlue, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: alertRed, width: 2),
        ),
      ),
    );
  }

  // 3. Dark Theme Definition (Crucial for Security Apps)
  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      primaryColor: primaryBlue,
      scaffoldBackgroundColor: backgroundDark,

      // textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme),
      colorScheme: const ColorScheme.dark(
        primary: primaryBlue,
        secondary: accentNeon,
        error: alertRed,
        background: backgroundDark,
        surface: surfaceDark,
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryBlue,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surfaceDark,
        contentPadding: const EdgeInsets.all(16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade800, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: primaryBlue, width: 2),
        ),
      ),
    );
  }
}
