import 'package:flutter/material.dart';

abstract final class AppTheme {
  static ThemeData get lightTheme {
    const colorScheme = ColorScheme.light(
      primary: Color(0xFF3157D5),
      onPrimary: Colors.white,
      secondary: Color(0xFFFFB545),
      onSecondary: Color(0xFF2A1A00),
      surface: Color(0xFFFFFFFF),
      onSurface: Color(0xFF172033),
      outline: Color(0xFFD7DDEA),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: const Color(0xFFF6F8FC),
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFFF6F8FC),
        foregroundColor: Color(0xFF172033),
        elevation: 0,
        centerTitle: false,
      ),
      cardTheme: const CardThemeData(
        elevation: 0,
        color: Colors.white,
        margin: EdgeInsets.zero,
      ),
    );
  }
}
