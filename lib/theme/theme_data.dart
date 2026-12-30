import 'package:flutter/material.dart';

const _brandBlue = Color(0xFF1565C0);
const _ink = Color(0xFF111827);
const _muted = Color(0xFF6B7280);

ThemeData getApplicationTheme() {
  final base = ThemeData(
    useMaterial3: true,
    primaryColor: _brandBlue,
    scaffoldBackgroundColor: const Color(0xFFF6F7F9),
    fontFamily: 'PlusJakartaSansRegular',
  );

  return base.copyWith(
    colorScheme: base.colorScheme.copyWith(
      primary: _brandBlue,
      surface: Colors.white,
      onSurface: _ink,
    ),
    textTheme: const TextTheme(
      displaySmall: TextStyle(
        fontFamily: 'PlusJakartaSansBold',
        fontSize: 32,
        fontWeight: FontWeight.w700,
        height: 1.2,
        color: _ink,
      ),
      headlineMedium: TextStyle(
        fontFamily: 'PlusJakartaSansBold',
        fontSize: 24,
        fontWeight: FontWeight.w700,
        height: 1.25,
        color: _ink,
      ),
      headlineSmall: TextStyle(
        fontFamily: 'PlusJakartaSansSemiBold',
        fontSize: 20,
        fontWeight: FontWeight.w600,
        height: 1.3,
        color: _ink,
      ),
      titleLarge: TextStyle(
        fontFamily: 'PlusJakartaSansSemiBold',
        fontSize: 18,
        fontWeight: FontWeight.w600,
        height: 1.35,
        color: _ink,
      ),
      titleMedium: TextStyle(
        fontFamily: 'PlusJakartaSansSemiBold',
        fontSize: 16,
        fontWeight: FontWeight.w600,
        height: 1.35,
        color: _ink,
      ),
      bodyLarge: TextStyle(
        fontFamily: 'PlusJakartaSansRegular',
        fontSize: 16,
        fontWeight: FontWeight.w400,
        height: 1.5,
        color: _ink,
      ),
      bodyMedium: TextStyle(
        fontFamily: 'PlusJakartaSansRegular',
        fontSize: 14,
        fontWeight: FontWeight.w400,
        height: 1.45,
        color: _ink,
      ),
      bodySmall: TextStyle(
        fontFamily: 'PlusJakartaSansRegular',
        fontSize: 12,
        fontWeight: FontWeight.w400,
        height: 1.4,
        color: _muted,
      ),
      labelLarge: TextStyle(
        fontFamily: 'PlusJakartaSansSemiBold',
        fontSize: 14,
        fontWeight: FontWeight.w600,
        height: 1.2,
        color: Colors.white,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: _brandBlue,
        foregroundColor: Colors.white,
        elevation: 0,
        textStyle: const TextStyle(
          fontFamily: 'PlusJakartaSansSemiBold',
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: _brandBlue,
        textStyle: const TextStyle(
          fontFamily: 'PlusJakartaSansSemiBold',
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      hintStyle: const TextStyle(
        fontFamily: 'PlusJakartaSansRegular',
        fontSize: 14,
        color: _muted,
      ),
      labelStyle: const TextStyle(
        fontFamily: 'PlusJakartaSansRegular',
        fontSize: 14,
        color: _muted,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
      ),
    ),
  );
}
