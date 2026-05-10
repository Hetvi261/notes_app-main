import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  // Premium palette
  static const Color primary = Color(0xFF1E1E2C);
  static const Color accent = Color(0xFF6366F1); // Indigo
  static const Color background = Color(0xFFF8FAFC);
  static const Color surface = Colors.white;
  static const Color textPrimary = Color(0xFF0F172A);
  static const Color textSecondary = Color(0xFF64748B);
  static const Color error = Color(0xFFEF4444);
  static const Color success = Color(0xFF10B981);

  static const List<Color> noteColors = [
    Color(0xFFFFE4E6), // Soft Rose
    Color(0xFFDCFCE7), // Soft Green
    Color(0xFFDBEAFE), // Soft Blue
    Color(0xFFFEF3C7), // Soft Amber
    Color(0xFFF3E8FF), // Soft Purple
    Color(0xFFFAE8FF), // Soft Fuchsia
  ];

  static const List<Color> noteBorderColors = [
    Color(0xFFFDA4AF),
    Color(0xFF86EFAC),
    Color(0xFF93C5FD),
    Color(0xFFFCD34D),
    Color(0xFFD8B4FE),
    Color(0xFFF0ABFC),
  ];
}

ThemeData buildAppTheme() {
  final baseText = GoogleFonts.outfitTextTheme();

  return ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.accent,
      primary: AppColors.primary,
      onPrimary: Colors.white,
      secondary: AppColors.accent,
      onSecondary: Colors.white,
      surface: AppColors.surface,
      error: AppColors.error,
    ),
    scaffoldBackgroundColor: AppColors.background,
    textTheme: baseText.copyWith(
      displayLarge: baseText.displayLarge?.copyWith(color: AppColors.textPrimary, fontWeight: FontWeight.bold),
      displayMedium: baseText.displayMedium?.copyWith(color: AppColors.textPrimary, fontWeight: FontWeight.bold),
      displaySmall: baseText.displaySmall?.copyWith(color: AppColors.textPrimary, fontWeight: FontWeight.bold),
      headlineLarge: baseText.headlineLarge?.copyWith(color: AppColors.textPrimary, fontWeight: FontWeight.bold),
      headlineMedium: baseText.headlineMedium?.copyWith(color: AppColors.textPrimary, fontWeight: FontWeight.bold),
      headlineSmall: baseText.headlineSmall?.copyWith(color: AppColors.textPrimary, fontWeight: FontWeight.bold),
      titleLarge: baseText.titleLarge?.copyWith(color: AppColors.textPrimary, fontWeight: FontWeight.w600),
      titleMedium: baseText.titleMedium?.copyWith(color: AppColors.textPrimary, fontWeight: FontWeight.w600),
      titleSmall: baseText.titleSmall?.copyWith(color: AppColors.textPrimary, fontWeight: FontWeight.w600),
      bodyLarge: baseText.bodyLarge?.copyWith(color: AppColors.textPrimary),
      bodyMedium: baseText.bodyMedium?.copyWith(color: AppColors.textSecondary),
      labelLarge: baseText.labelLarge?.copyWith(color: AppColors.textSecondary, fontWeight: FontWeight.w500),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: true,
      iconTheme: const IconThemeData(color: AppColors.textPrimary, size: 24),
      titleTextStyle: GoogleFonts.outfit(
        color: AppColors.textPrimary,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
      systemOverlayStyle: SystemUiOverlayStyle.dark,
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: AppColors.accent,
      foregroundColor: Colors.white,
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
    cardTheme: CardThemeData(
      color: AppColors.surface,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: Colors.grey.withOpacity(0.1), width: 1),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: Colors.grey.withOpacity(0.2)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: Colors.grey.withOpacity(0.2)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: AppColors.accent, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: AppColors.error, width: 1),
      ),
      hintStyle: GoogleFonts.outfit(color: AppColors.textSecondary.withOpacity(0.5)),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        textStyle: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.primary,
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        side: const BorderSide(color: AppColors.primary, width: 1.5),
        textStyle: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppColors.accent,
        textStyle: GoogleFonts.outfit(fontSize: 14, fontWeight: FontWeight.w600),
      ),
    ),
  );
}
