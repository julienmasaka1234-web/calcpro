// core/themes/dark_theme.dart
import 'package:flutter/material.dart';

class DarkTheme {
  // Modern dark calculator inspired by TI-84
  static const Color background = Color(0xFF1A1A1A);
  static const Color displayBg = Color(0xFF2D2D2D);
  static const Color displayText = Color(0xFF00E676);
  
  static const Color buttonNumber = Color(0xFF424242);
  static const Color buttonOperator = Color(0xFF0D47A1);
  static const Color buttonFunction = Color(0xFF00695C);
  static const Color buttonSpecial = Color(0xFFC62828);
  
  static const Color buttonTextLight = Colors.white;
  static const Color shiftColor = Color(0xFFFFB300);
  static const Color alphaColor = Color(0xFFFF6E40);

  static ThemeData get theme {
    return ThemeData(
      brightness: Brightness.dark,
      primaryColor: buttonOperator,
      scaffoldBackgroundColor: background,
      
      colorScheme: const ColorScheme.dark(
        primary: buttonOperator,
        secondary: buttonFunction,
        surface: background,
        error: buttonSpecial,
      ),
      
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFF212121),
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
          color: Colors.white70,
        ),
      ),
      
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
    );
  }
}