// core/themes/retro_theme.dart
import 'package:flutter/material.dart';

class RetroTheme {
  // 1980s LCD calculator style
  static const Color background = Color(0xFF4A5568);
  static const Color displayBg = Color(0xFF9CB891);
  static const Color displayText = Color(0xFF1A202C);
  
  static const Color buttonNumber = Color(0xFF2D3748);
  static const Color buttonOperator = Color(0xFF4A5568);
  static const Color buttonFunction = Color(0xFF718096);
  static const Color buttonSpecial = Color(0xFFA0AEC0);
  
  static const Color buttonTextLight = Color(0xFFF7FAFC);
  static const Color shiftColor = Color(0xFFED8936);
  static const Color alphaColor = Color(0xFFFC8181);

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
        backgroundColor: Color(0xFF2D3748),
        foregroundColor: Color(0xFFF7FAFC),
        elevation: 0,
      ),
      
      textTheme: const TextTheme(
        displayLarge: TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.w600,
          color: displayText,
          fontFamily: 'LCD',
          letterSpacing: 2,
        ),
        displayMedium: TextStyle(
          fontSize: 24,
          color: displayText,
          fontFamily: 'LCD',
          letterSpacing: 1.5,
        ),
        bodyLarge: TextStyle(
          fontSize: 16,
          color: Color(0xFFE2E8F0),
        ),
      ),
      
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(4),
          ),
        ),
      ),
    );
  }
}