// core/utils/haptic_feedback.dart
import 'package:flutter/services.dart';
// import 'package:flutter_vibrate/flutter_vibrate.dart';

class HapticFeedbackHelper {
  static Future<void> light() async {
    try {
      // Vibrate.canVibrate and Vibrate.feedback removed due to flutter_vibrate dependency removal
      HapticFeedback.lightImpact();
    } catch (e) {
      // Fallback to system haptic
      HapticFeedback.lightImpact();
    }
  }

  static Future<void> medium() async {
    try {
      // Vibrate.canVibrate and Vibrate.feedback removed due to flutter_vibrate dependency removal
      HapticFeedback.mediumImpact();
    } catch (e) {
      HapticFeedback.mediumImpact();
    }
  }

  static Future<void> heavy() async {
    try {
      // Vibrate.canVibrate and Vibrate.feedback removed due to flutter_vibrate dependency removal
      HapticFeedback.heavyImpact();
    } catch (e) {
      HapticFeedback.heavyImpact();
    }
  }

  static Future<void> selection() async {
    try {
      // Vibrate.canVibrate and Vibrate.feedback removed due to flutter_vibrate dependency removal
      HapticFeedback.selectionClick();
    } catch (e) {
      HapticFeedback.selectionClick();
    }
  }
}