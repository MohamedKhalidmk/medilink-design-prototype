import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Color palette
  static const Color darkBlue = Color(0xFF06283D);
  static const Color primaryBlue = Color(0xFF1363DF);
  static const Color accentBlue = Color(0xFF47B5FF);
  static const Color lightBackground = Color(0xFFDFF6FF);
  static const Color textColor = darkBlue;
  static const Color subtitleColor = Color(
    0xFF5A7CA7,
  ); // Slightly lighter for subtitles
  static const Color errorColor = Color(0xFFE74C3C);
  static const Color successColor = Color(0xFF2ECC71);
  static const Color blueLightest = Color(0xFFEAF6FF);
  static const Color blueLighter = Color(0xFFB3D8F8);
  static const Color blueLight = Color(0xFF7EC6F7);
  static const Color blueDark = Color(0xFF0B3A6A);
  static const Color blueDarker = Color(0xFF021B33);
  static const Color accentCyan = Color(0xFF4ECDC4); // For vibrant accents
  static const Color accentPurple = Color(0xFF6C63FF); // For gradient

  // Category Colors
  static const Color doctorsCategoryColor = Color(0xFFDFF6FF);
  static const Color doctorsIconColor = primaryBlue;
  static const Color medicationsCategoryColor = Color(0xFFDFF6FF);
  static const Color medicationsIconColor = accentBlue;
  static const Color labsCategoryColor = Color(0xFFDFF6FF);
  static const Color labsIconColor = Color(0xFF1363DF);

  // Animation Durations
  static const Duration searchBarFadeDuration = Duration(milliseconds: 200);
  static const Duration searchBarSlideDuration = Duration(milliseconds: 300);
  static const Curve searchBarCurve = Curves.easeInOut;

  // Shadow Properties
  static final BoxShadow standardShadow = BoxShadow(
    color: darkBlue.withOpacity(0.04),
    blurRadius: 8,
    offset: const Offset(0, 2),
  );

  // Gradients
  static const LinearGradient blueHeaderGradient = LinearGradient(
    colors: [primaryBlue, accentBlue],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  static const LinearGradient accentFabGradient = LinearGradient(
    colors: [accentCyan, accentPurple],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  static const LinearGradient cardGradient = LinearGradient(
    colors: [blueLightest, lightBackground],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.light(
        primary: primaryBlue,
        secondary: accentBlue,
        surface: lightBackground,
        error: errorColor,
        onPrimary: Colors.white,
        onSecondary: darkBlue,
        onSurface: darkBlue,
        onError: Colors.white,
      ),
      scaffoldBackgroundColor: lightBackground,
      cardTheme: CardTheme(
        color: Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        shadowColor: darkBlue.withOpacity(0.04),
        surfaceTintColor: Colors.transparent,
      ),
      textTheme: GoogleFonts.interTextTheme(
        TextTheme(
          displayLarge: TextStyle(
            color: textColor,
            fontSize: 32,
            fontWeight: FontWeight.w700,
          ),
          displayMedium: TextStyle(
            color: textColor,
            fontSize: 24,
            fontWeight: FontWeight.w700,
          ),
          titleLarge: TextStyle(
            color: textColor,
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
          bodyLarge: TextStyle(
            color: textColor,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
          bodyMedium: TextStyle(
            color: subtitleColor,
            fontSize: 14,
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
      iconTheme: const IconThemeData(color: primaryBlue),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: lightBackground,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: primaryBlue, width: 1),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: errorColor, width: 1),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryBlue,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 0,
          shadowColor: Colors.transparent,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: accentBlue,
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: primaryBlue,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: GoogleFonts.inter(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: Colors.white,
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: Colors.white,
        elevation: 8,
        shadowColor: darkBlue.withOpacity(0.04),
        surfaceTintColor: Colors.transparent,
        indicatorColor: accentBlue.withOpacity(0.2),
        labelTextStyle: WidgetStateProperty.all(
          const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: lightBackground,
        thickness: 1,
      ),
    );
  }
}
