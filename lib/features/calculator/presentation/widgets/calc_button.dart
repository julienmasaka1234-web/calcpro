// features/calculator/presentation/widgets/calc_button.dart
import 'package:flutter/material.dart';
import '../../../../core/enums/button_type.dart';
import '../../../../core/enums/calculator_mode.dart';
import '../../../../core/constants/app_constants.dart';

class CalcButton extends StatelessWidget {
  final String label;
  final String? shiftLabel;
  final String? alphaLabel;
  final VoidCallback? onPressed;
  final VoidCallback? onShiftPressed;
  final VoidCallback? onAlphaPressed;
  final ButtonType type;
  final CalculatorMode currentMode;
  final double flex;
  final Color? customColor;

  const CalcButton({
    super.key,
    required this.label,
    this.shiftLabel,
    this.alphaLabel,
    this.onPressed,
    this.onShiftPressed,
    this.onAlphaPressed,
    this.type = ButtonType.number,
    this.currentMode = CalculatorMode.normal,
    this.flex = 1.0,
    this.customColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    
    return Expanded(
      flex: (flex * 10).round(),
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.buttonSpacing),
        child: Material(
          color: _getBackgroundColor(theme),
          borderRadius: BorderRadius.circular(AppConstants.buttonRadius),
          elevation: 3,
          child: InkWell(
            onTap: _handleTap,
            borderRadius: BorderRadius.circular(AppConstants.buttonRadius),
            child: Container(
              height: AppConstants.buttonHeight,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppConstants.buttonRadius),
                border: Border.all(
                  color: isDark 
                    ? Colors.white.withOpacity(0.1)
                    : Colors.black.withOpacity(0.1),
                  width: 1,
                ),
              ),
              child: Stack(
                children: [
                  // Main label
                  Center(
                    child: Text(
                      label,
                      style: TextStyle(
                        fontSize: _getFontSize(),
                        fontWeight: FontWeight.w600,
                        color: _getTextColor(theme),
                      ),
                    ),
                  ),
                  
                  // Shift label (top-left, orange/yellow)
                  if (shiftLabel != null)
                    Positioned(
                      top: 4,
                      left: 6,
                      child: Text(
                        shiftLabel!,
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: _getShiftColor(theme),
                        ),
                      ),
                    ),
                  
                  // Alpha label (top-right, red)
                  if (alphaLabel != null)
                    Positioned(
                      top: 4,
                      right: 6,
                      child: Text(
                        alphaLabel!,
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: _getAlphaColor(theme),
                        ),
                      ),
                    ),
                  
                  // Mode indicator
                  if (_showModeIndicator())
                    Positioned(
                      bottom: 2,
                      right: 4,
                      child: Container(
                        width: 6,
                        height: 6,
                        decoration: BoxDecoration(
                          color: currentMode == CalculatorMode.shift
                              ? _getShiftColor(theme)
                              : _getAlphaColor(theme),
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _handleTap() {
    switch (currentMode) {
      case CalculatorMode.normal:
        onPressed?.call();
        break;
      case CalculatorMode.shift:
        if (onShiftPressed != null) {
          onShiftPressed?.call();
        } else {
          onPressed?.call();
        }
        break;
      case CalculatorMode.alpha:
        if (onAlphaPressed != null) {
          onAlphaPressed?.call();
        } else {
          onPressed?.call();
        }
        break;
    }
  }

  bool _showModeIndicator() {
    return currentMode != CalculatorMode.normal &&
        ((currentMode == CalculatorMode.shift && shiftLabel != null) ||
            (currentMode == CalculatorMode.alpha && alphaLabel != null));
  }

  Color _getBackgroundColor(ThemeData theme) {
    if (customColor != null) return customColor!;
    
    switch (type) {
      case ButtonType.number:
        return theme.brightness == Brightness.dark
            ? const Color(0xFF424242)
            : const Color(0xFF37474F);
      case ButtonType.operator:
        return theme.brightness == Brightness.dark
            ? const Color(0xFF0D47A1)
            : const Color(0xFF1976D2);
      case ButtonType.function:
        return theme.brightness == Brightness.dark
            ? const Color(0xFF00695C)
            : const Color(0xFF0288D1);
      case ButtonType.special:
        return theme.brightness == Brightness.dark
            ? const Color(0xFFC62828)
            : const Color(0xFFD32F2F);
      case ButtonType.navigation:
        return theme.brightness == Brightness.dark
            ? const Color(0xFF424242)
            : const Color(0xFF616161);
    }
  }

  Color _getTextColor(ThemeData theme) {
    return Colors.white;
  }

  Color _getShiftColor(ThemeData theme) {
    return theme.brightness == Brightness.dark
        ? const Color(0xFFFFB300)
        : const Color(0xFFFFA726);
  }

  Color _getAlphaColor(ThemeData theme) {
    return theme.brightness == Brightness.dark
        ? const Color(0xFFFF6E40)
        : const Color(0xFFEF5350);
  }

  double _getFontSize() {
    if (label.length > 4) return 14;
    if (label.length > 2) return 16;
    return 18;
  }
}
