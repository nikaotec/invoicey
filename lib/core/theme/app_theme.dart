import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'design_tokens.dart';

class AppTheme {
  static ThemeData get light {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.light(
        primary: AppDesignTokens.primary,
        onPrimary: Colors.black,
        surface: AppDesignTokens.background,
        onSurface: AppDesignTokens.textPrimary,
        error: AppDesignTokens.danger,
      ),
      scaffoldBackgroundColor: AppDesignTokens.background,
      textTheme: GoogleFonts.interTextTheme().copyWith(
        displayLarge: GoogleFonts.inter(
          color: AppDesignTokens.textPrimary,
          fontWeight: FontWeight.bold,
        ),
        headlineMedium: GoogleFonts.inter(
          color: AppDesignTokens.textPrimary,
          fontWeight: FontWeight.w600,
        ),
        bodyLarge: GoogleFonts.inter(color: AppDesignTokens.textPrimary),
        bodyMedium: GoogleFonts.inter(color: AppDesignTokens.textSecondary),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppDesignTokens.background,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: AppDesignTokens.textPrimary,
          fontSize: AppDesignTokens.fontTitle,
          fontWeight: FontWeight.bold,
        ),
        iconTheme: IconThemeData(color: AppDesignTokens.textPrimary, size: 22),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppDesignTokens.primary,
          foregroundColor: Colors.black,
          elevation: 0,
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppDesignTokens.radiusMd),
          ),
          textStyle: GoogleFonts.inter(
            fontWeight: FontWeight.bold,
            fontSize: AppDesignTokens.fontBody,
          ),
        ),
      ),
      cardTheme: CardThemeData(
        color: AppDesignTokens.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDesignTokens.radiusMd),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppDesignTokens.surface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDesignTokens.radiusMd),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.all(16),
        labelStyle: const TextStyle(color: AppDesignTokens.textSecondary),
      ),
    );
  }
}
