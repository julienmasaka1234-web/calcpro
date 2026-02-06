// core/utils/math_parser.dart
import 'package:math_expressions/math_expressions.dart';
import '../enums/angle_unit.dart';
import '../constants/math_constants.dart';

class MathParser {
  Future<String> evaluate(
    String expression, {
    required AngleUnit angleUnit,
    required int precision,
  }) async {
    try {
      // Replace special symbols
      String processed = _preprocessExpression(expression);
      
      // Parse expression
      Parser p = Parser();
      Expression exp = p.parse(processed);
      
      // Create context with custom functions
      ContextModel cm = ContextModel();
      
      // Add constants
      cm.bindVariable(Variable('π'), Number(MathConstants.pi));
      cm.bindVariable(Variable('e'), Number(MathConstants.e));
      cm.bindVariable(Variable('phi'), Number(MathConstants.phi));
      
      // Evaluate
      double result = exp.evaluate(EvaluationType.REAL, cm);
      
      // Handle angle conversions for trig functions
      result = _handleAngleConversion(result, angleUnit);
      
      // Format result
      return _formatResult(result, precision);
    } catch (e) {
      throw Exception('Syntax Error');
    }
  }

  String _preprocessExpression(String expr) {
    String result = expr;
    
    // Replace special characters
    result = result.replaceAll('×', '*');
    result = result.replaceAll('÷', '/');
    result = result.replaceAll('√', 'sqrt');
    result = result.replaceAll('π', '${MathConstants.pi}');
    result = result.replaceAll('e', '${MathConstants.e}');
    
    // Handle implicit multiplication (2π → 2*π)
    result = result.replaceAllMapped(
      RegExp(r'(\d)([a-zA-Z])'),
      (match) => '${match.group(1)}*${match.group(2)}',
    );
    
    // Handle parentheses multiplication (2(3) → 2*(3))
    result = result.replaceAllMapped(
      RegExp(r'(\d)\('),
      (match) => '${match.group(1)}*(',
    );
    
    return result;
  }

  double _handleAngleConversion(double value, AngleUnit unit) {
    // This is simplified - actual implementation would track
    // which functions were used and convert appropriately
    return value;
  }

  String _formatResult(double result, int precision) {
    if (result.isNaN || result.isInfinite) {
      throw Exception('Math Error');
    }
    
    // Check if it's effectively an integer
    if ((result - result.roundToDouble()).abs() < 1e-10) {
      return result.round().toString();
    }
    
    // Scientific notation for very large/small numbers
    if (result.abs() > 1e10 || (result.abs() < 1e-6 && result != 0)) {
      return result.toStringAsExponential(precision - 1);
    }
    
    // Standard decimal notation
    String formatted = result.toStringAsFixed(precision);
    
    // Remove trailing zeros
    formatted = formatted.replaceAll(RegExp(r'\.?0+$'), '');
    
    return formatted;
  }

  // Advanced symbolic operations
  Future<Map<String, dynamic>> evaluateAdvanced(
    String expression, {
    required AngleUnit angleUnit,
    required int precision,
  }) async {
    final result = await evaluate(expression, 
      angleUnit: angleUnit, 
      precision: precision,
    );
    
    // Generate alternative forms
    final alternatives = generateAlternativeForms(result);
    
    return {
      'result': result,
      'alternatives': alternatives,
      'latex': _toLatex(expression),
    };
  }

  List<String> generateAlternativeForms(String result) {
    List<String> forms = [];
    
    try {
      double value = double.parse(result);
      
      // Decimal
      forms.add('Decimal: $result');
      
      // Fraction (simplified)
      final fraction = _toFraction(value);
      if (fraction != null) {
        forms.add('Fraction: $fraction');
      }
      
      // Scientific
      forms.add('Scientific: ${value.toStringAsExponential(4)}');
      
      // Binary (for integers)
      if (value == value.roundToDouble() && value.abs() < 1e9) {
        forms.add('Binary: ${value.toInt().toRadixString(2)}');
      }
      
      // Hexadecimal (for integers)
      if (value == value.roundToDouble() && value.abs() < 1e9) {
        forms.add('Hex: 0x${value.toInt().toRadixString(16).toUpperCase()}');
      }
    } catch (e) {
      // If not a simple number, return empty list
    }
    
    return forms;
  }

  String? _toFraction(double value, {int maxDenominator = 10000}) {
    if (value.isNaN || value.isInfinite) return null;
    
    final sign = value < 0 ? '-' : '';
    value = value.abs();
    
    int bestNum = value.round();
    int bestDen = 1;
    double bestError = (value - bestNum).abs();
    
    for (int den = 2; den <= maxDenominator; den++) {
      int num = (value * den).round();
      double error = (value - num / den).abs();
      
      if (error < bestError) {
        bestNum = num;
        bestDen = den;
        bestError = error;
        
        if (error < 1e-10) break; // Good enough
      }
    }
    
    if (bestDen == 1) {
      return null; // It's already an integer
    }
    
    return '$sign$bestNum/$bestDen';
  }

  String _toLatex(String expression) {
    // Basic conversion - can be enhanced
    String latex = expression;
    latex = latex.replaceAll('sqrt', r'\sqrt');
    latex = latex.replaceAll('*', r'\times ');
    latex = latex.replaceAll('/', r'\div ');
    latex = '${latex.replaceAll('^', '^{')}}';
    return latex;
  }

  // Matrix operations
  Future<List<List<double>>> solveMatrix(
    List<List<double>> matrix,
    String operation,
  ) async {
    // Placeholder for matrix operations
    // Would use vector_math package for actual implementation
    throw UnimplementedError('Matrix operations coming soon');
  }

  // Symbolic differentiation
  Future<String> differentiate(String expression, String variable) async {
    // Placeholder for symbolic differentiation
    throw UnimplementedError('Differentiation coming soon');
  }

  // Symbolic integration
  Future<String> integrate(String expression, String variable) async {
    // Placeholder for symbolic integration
    throw UnimplementedError('Integration coming soon');
  }

  /// Evaluates an expression for a range of x values for graphing.
  /// Returns a list of MapEntry<x, y> coordinates.
  List<MapEntry<double, double>> evaluateForGraphing(
    String expression, {
    required double xMin,
    required double xMax,
    required double step,
  }) {
    List<MapEntry<double, double>> points = [];
    try {
      String processed = _preprocessExpression(expression);
      Parser p = Parser();
      Expression exp = p.parse(processed);
      ContextModel cm = ContextModel();

      for (double x = xMin; x <= xMax; x += step) {
        cm.bindVariable(Variable('x'), Number(x));
        double y = exp.evaluate(EvaluationType.REAL, cm);

        if (y.isFinite && y.abs() < double.infinity) { // Filter out non-finite or extremely large values
          points.add(MapEntry(x, y));
        }
      }
    } catch (e) {
      // Return empty points or log error if parsing/evaluation fails
      // For graphing, an empty list is often sufficient to indicate no plot.
    }
    return points;
  }
}