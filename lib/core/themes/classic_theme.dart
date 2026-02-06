// core/themes/classic_theme.dart
import 'package:flutter/material.dart';

class ClassicTheme {
  // Casio fx-991 inspired colors
  static const Color background = Color(0xFFF5F5F5);
  static const Color displayBg = Color(0xFFE8F5E9);
  static const Color displayText = Color(0xFF1B5E20);
  
  static const Color buttonNumber = Color(0xFF37474F);
  static const Color buttonOperator = Color(0xFF1976D2);
  static const Color buttonFunction = Color(0xFF0288D1);
  static const Color buttonSpecial = Color(0xFFD32F2F);
  
  static const Color buttonTextLight = Colors.white;
  static const Color shiftColor = Color(0xFFFFA726);
  static const Color alphaColor = Color(0xFFEF5350);

  static ThemeData get theme {
    return ThemeData(
      brightness: Brightness.light,
      primaryColor: buttonOperator,
      scaffoldBackgroundColor: background,
      
      colorScheme: const ColorScheme.light(
        primary: buttonOperator,
        secondary: buttonFunction,
        surface: background,
        error: buttonSpecial,
      ),
      
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFF263238),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      
      textTheme: const TextTheme(
        displayLarge: TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.bold,
          color: displayText,
          fontFamily: 'Calculator',
        ),
        displayMedium: TextStyle(
          fontSize: 24,
          color: displayText,
          fontFamily: 'Calculator',
        ),
        bodyLarge: TextStyle(
          fontSize: 16,
          color: Colors.black87,
        ),
      ),
      
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 3,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
    );
  }
}