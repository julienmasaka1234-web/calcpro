// features/electrical/domain/entities/electrical_formula.dart
import 'package:equatable/equatable.dart';

class ElectricalFormula extends Equatable {
  final String id;
  final String name;
  final String category;
  final String description;
  final String formula;
  final String latexFormula;
  final List<FormulaVariable> variables;
  final String? notes;
  final String? diagramAsset;

  const ElectricalFormula({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.formula,
    required this.latexFormula,
    required this.variables,
    this.notes,
    this.diagramAsset,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        category,
        description,
        formula,
        latexFormula,
        variables,
        notes,
        diagramAsset,
      ];
}

class FormulaVariable extends Equatable {
  final String symbol;
  final String name;
  final String unit;
  final String? description;

  const FormulaVariable({
    required this.symbol,
    required this.name,
    required this.unit,
    this.description,
  });

  @override
  List<Object?> get props => [symbol, name, unit, description];
}