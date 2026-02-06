// features/electrical/domain/entities/solver_result.dart
import 'package:equatable/equatable.dart';

class SolverResult extends Equatable {
  final String variable;
  final double value;
  final String unit;
  final List<CalculationStep> steps;

  const SolverResult({
    required this.variable,
    required this.value,
    required this.unit,
    required this.steps,
  });

  @override
  List<Object?> get props => [variable, value, unit, steps];
}

class CalculationStep extends Equatable {
  final String description;
  final String formula;
  final String? substitution;
  final String? result;

  const CalculationStep({
    required this.description,
    required this.formula,
    this.substitution,
    this.result,
  });

  @override
  List<Object?> get props => [description, formula, substitution, result];
}