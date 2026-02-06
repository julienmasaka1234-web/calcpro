// features/calculator/presentation/widgets/natural_display.dart
import 'package:flutter/material.dart';
import 'package:flutter_math_fork/flutter_math.dart';

class NaturalDisplay extends StatelessWidget {
  final String expression;

  const NaturalDisplay({
    super.key,
    required this.expression,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textColor = theme.textTheme.displayLarge?.color ?? Colors.black;

    try {
      // Convert expression to LaTeX
      final latex = _convertToLatex(expression);
      
      return Math.tex(
        latex,
        textStyle: TextStyle(
          fontSize: 28,
          color: textColor,
          fontWeight: FontWeight.w500,
        ),
        mathStyle: MathStyle.display,
      );
    } catch (e) {
      // Fallback to plain text if LaTeX parsing fails
      return Text(
        expression,
        style: theme.textTheme.displayLarge,
      );
    }
  }

  String _convertToLatex(String expr) {
    String latex = expr;

    // Replace operators
    latex = latex.replaceAll('×', r'\times ');
    latex = latex.replaceAll('÷', r'\div ');
    latex = latex.replaceAll('*', r'\times ');
    latex = latex.replaceAll('/', r'\div ');
    
    // Replace symbols
    latex = latex.replaceAll('√', r'\sqrt');
    latex = latex.replaceAll('π', r'\pi');
    latex = latex.replaceAll('∞', r'\infty');
    latex = latex.replaceAll('∫', r'\int');
    latex = latex.replaceAll('Σ', r'\sum');
    
    // Handle powers with proper grouping
    latex = _convertPowers(latex);
    
    // Handle fractions
    latex = _convertFractions(latex);
    
    // Handle functions
    latex = _convertFunctions(latex);
    
    // Handle square root with content
    latex = latex.replaceAllMapped(
      RegExp(r'\\sqrt\(([^)]+)\)'),
      (match) => r'\sqrt{' + match.group(1)! + '}',
    );
    
    return latex;
  }

  String _convertPowers(String latex) {
    // Convert x^2 to x^{2}
    return latex.replaceAllMapped(
      RegExp(r'\^(\d+|\([^)]+\))'),
      (match) {
        final power = match.group(1)!;
        if (power.startsWith('(')) {
          return '^{${power.substring(1, power.length - 1)}}';
        }
        return '^{$power}';
      },
    );
  }

  String _convertFractions(String latex) {
    // Simple fraction detection: a÷b or a/b
    return latex.replaceAllMapped(
      RegExp(r'(\d+\.?\d*)\s*(?:\\div|/)\s*(\d+\.?\d*)'),
      (match) => r'\frac{' + match.group(1)! + '}{' + match.group(2)! + '}',
    );
  }

  String _convertFunctions(String latex) {
    // Convert function names to LaTeX
    final functions = {
      'sin': r'\sin',
      'cos': r'\cos',
      'tan': r'\tan',
      'log': r'\log',
      'ln': r'\ln',
      'asin': r'\arcsin',
      'acos': r'\arccos',
      'atan': r'\arctan',
      'sinh': r'\sinh',
      'cosh': r'\cosh',
      'tanh': r'\tanh',
    };

    functions.forEach((key, value) {
      latex = latex.replaceAll(key, value);
    });

    return latex;
  }
}