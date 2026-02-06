// features/calculator/data/models/calculation_history.dart
import 'package:hive/hive.dart';
import 'package:equatable/equatable.dart';

part 'calculation_history.g.dart';

@HiveType(typeId: 0)
class CalculationHistory extends Equatable {
  @HiveField(0)
  final String id;
  
  @HiveField(1)
  final String expression;
  
  @HiveField(2)
  final String result;
  
  @HiveField(3)
  final DateTime timestamp;
  
  @HiveField(4)
  final String? latexExpression;
  
  @HiveField(5)
  final String? alternativeForms;

  const CalculationHistory({
    required this.id,
    required this.expression,
    required this.result,
    required this.timestamp,
    this.latexExpression,
    this.alternativeForms,
  });

  @override
  List<Object?> get props => [
        id,
        expression,
        result,
        timestamp,
        latexExpression,
        alternativeForms,
      ];

  CalculationHistory copyWith({
    String? id,
    String? expression,
    String? result,
    DateTime? timestamp,
    String? latexExpression,
    String? alternativeForms,
  }) {
    return CalculationHistory(
      id: id ?? this.id,
      expression: expression ?? this.expression,
      result: result ?? this.result,
      timestamp: timestamp ?? this.timestamp,
      latexExpression: latexExpression ?? this.latexExpression,
      alternativeForms: alternativeForms ?? this.alternativeForms,
    );
  }
}