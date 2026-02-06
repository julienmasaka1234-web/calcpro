// features/electrical/presentation/screens/solver_detail_screen.dart
import 'package:flutter/material.dart';
import '../../domain/entities/electrical_formula.dart';
import '../../domain/entities/solver_result.dart';
import '../widgets/formula_display.dart';
import '../widgets/step_by_step.dart';
import '../widgets/circuit_diagram.dart';

import 'dart:math' as math;

class SolverDetailScreen extends StatefulWidget {
  final ElectricalFormula formula;

  const SolverDetailScreen({
    super.key,
    required this.formula,
  });

  @override
  State<SolverDetailScreen> createState() => _SolverDetailScreenState();
}

class _SolverDetailScreenState extends State<SolverDetailScreen> {
  final Map<String, TextEditingController> _controllers = {};
  final Map<String, double?> _values = {};
  SolverResult? _result;
  bool _showSteps = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    for (var variable in widget.formula.variables) {
      _controllers[variable.symbol] = TextEditingController();
      _values[variable.symbol] = null;
    }
  }

  @override
  void dispose() {
    for (var controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.formula.name.split(' / ')[0]),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Formula display
            FormulaDisplay(formula: widget.formula),

            const SizedBox(height: 24),

            // Circuit diagram (if available)
            if (widget.formula.diagramAsset != null)
              CircuitDiagram(assetPath: widget.formula.diagramAsset!),

            // Description
            Text(
              widget.formula.description,
              style: theme.textTheme.bodyLarge,
            ),

            if (widget.formula.notes != null) ...[
              const SizedBox(height: 8),
              Text(
                widget.formula.notes!,
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontStyle: FontStyle.italic,
                  color: theme.textTheme.bodySmall?.color,
                ),
              ),
            ],

            const SizedBox(height: 24),
            const Divider(),
            const SizedBox(height: 16),

            // Variable inputs
            Text(
              'Enter Values',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),

            ...widget.formula.variables.map((variable) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: TextField(
                  controller: _controllers[variable.symbol],
                  decoration: InputDecoration(
                    labelText: '${variable.name} (${variable.symbol})',
                    suffixText: variable.unit,
                    helperText: variable.description,
                    border: const OutlineInputBorder(),
                    filled: true,
                  ),
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                    signed: true,
                  ),
                  onChanged: (value) {
                    setState(() {
                      _values[variable.symbol] = double.tryParse(value);
                      _calculateIfPossible();
                    });
                  },
                ),
              );
            }),

            // Error message
            if (_errorMessage != null)
              Container(
                padding: const EdgeInsets.all(12),
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: theme.colorScheme.error.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: theme.colorScheme.error,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.error_outline,
                      color: theme.colorScheme.error,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        _errorMessage!,
                        style: TextStyle(
                          color: theme.colorScheme.error,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

            // Result
            if (_result != null)
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: theme.colorScheme.primary,
                    width: 2,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Result',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: theme.colorScheme.primary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${_result!.variable} = ${_result!.value.toStringAsFixed(4)} ${_result!.unit}',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

            // Show steps button
            if (_result != null)
              Padding(
                padding: const EdgeInsets.only(top: 16),
                child: OutlinedButton.icon(
                  onPressed: () {
                    setState(() {
                      _showSteps = !_showSteps;
                    });
                  },
                  icon: Icon(_showSteps
                      ? Icons.keyboard_arrow_up
                      : Icons.keyboard_arrow_down),
                  label: Text(_showSteps ? 'Hide Steps' : 'Show Steps'),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 48),
                  ),
                ),
              ),

            // Steps
            if (_showSteps && _result != null) ...[
              const SizedBox(height: 16),
              StepByStep(steps: _result!.steps),
            ],
          ],
        ),
      ),
    );
  }

  void _calculateIfPossible() {
    _errorMessage = null;

    // Count filled values
    final filledValues = _values.values.where((v) => v != null).length;
    final totalVariables = widget.formula.variables.length;

    // Check if we can calculate
    if (filledValues == totalVariables - 1) {
      // Find the unknown variable
      String? unknownVar;
      for (var entry in _values.entries) {
        if (entry.value == null) {
          unknownVar = entry.key;
          break;
        }
      }

      if (unknownVar != null) {
        try {
          _result = _calculateResult(unknownVar);
        } catch (e) {
          _errorMessage = 'Calculation error: ${e.toString()}';
          _result = null;
        }
      }
    } else if (filledValues == totalVariables) {
      _errorMessage = 'All values are filled. Clear one to calculate it.';
      _result = null;
    } else {
      _result = null;
    }
  }

  SolverResult _calculateResult(String unknownVar) {
    // Implement specific calculations based on formula ID
    switch (widget.formula.id) {
      case 'ohms_law':
        return _solveOhmsLaw(unknownVar);
      case 'power':
        return _solvePower(unknownVar);
      case 'voltage_divider':
        return _solveVoltageDivider(unknownVar);
      case 'rc_circuit':
        return _solveRCCircuit(unknownVar);
      case 'transformer':
        return _solveTransformer(unknownVar);
      case 'series_resistors':
        return _solveSeriesResistors(unknownVar);
      case 'parallel_resistors':
        return _solveParallelResistors(unknownVar);
      case 'capacitor_energy':
        return _solveCapacitorEnergy(unknownVar);
      case 'inductor_reactance':
        return _solveInductorReactance(unknownVar);
      default:
        throw Exception('Solver not implemented for this formula');
    }
  }

  SolverResult _solveOhmsLaw(String unknown) {
    final V = _values['V'];
    final R = _values['R'];
    final I = _values['I'];

    double result;
    List<CalculationStep> steps = [];

    if (unknown == 'V') {
      result = R! * I!;
      steps = [
        const CalculationStep(
          description: 'Using Ohm\'s Law',
          formula: 'V = R × I',
        ),
        CalculationStep(
          description: 'Substitute values',
          formula: 'V = R × I',
          substitution: 'V = $R × $I',
        ),
        CalculationStep(
          description: 'Calculate',
          formula: 'V = $result V',
          result: '$result V',
        ),
      ];
    } else if (unknown == 'R') {
      result = V! / I!;
      steps = [
        const CalculationStep(
          description: 'Using Ohm\'s Law',
          formula: 'V = R × I',
        ),
        const CalculationStep(
          description: 'Solve for R',
          formula: 'R = V / I',
        ),
        CalculationStep(
          description: 'Substitute values',
          formula: 'R = V / I',
          substitution: 'R = $V / $I',
        ),
        CalculationStep(
          description: 'Calculate',
          formula: 'R = $result Ω',
          result: '$result Ω',
        ),
      ];
    } else {
      // I
      result = V! / R!;
      steps = [
        const CalculationStep(
          description: 'Using Ohm\'s Law',
          formula: 'V = R × I',
        ),
        const CalculationStep(
          description: 'Solve for I',
          formula: 'I = V / R',
        ),
        CalculationStep(
          description: 'Substitute values',
          formula: 'I = V / R',
          substitution: 'I = $V / $R',
        ),
        CalculationStep(
          description: 'Calculate',
          formula: 'I = $result A',
          result: '$result A',
        ),
      ];
    }

    final variable = widget.formula.variables
        .firstWhere((v) => v.symbol == unknown);

    return SolverResult(
      variable: unknown,
      value: result,
      unit: variable.unit,
      steps: steps,
    );
  }

  SolverResult _solvePower(String unknown) {
    // Implementation for power calculations
    throw UnimplementedError('Power solver coming soon');
  }

  SolverResult _solveVoltageDivider(String unknown) {
    // Implementation for voltage divider
    throw UnimplementedError('Voltage divider solver coming soon');
  }

  SolverResult _solveRCCircuit(String unknown) {
    // Implementation for RC circuit
    throw UnimplementedError('RC circuit solver coming soon');
  }

  SolverResult _solveTransformer(String unknown) {
    // Implementation for transformer
    throw UnimplementedError('Transformer solver coming soon');
  }

  SolverResult _solveSeriesResistors(String unknown) {
    if (unknown != 'Rtotal') {
      throw Exception('Only Rtotal can be calculated for series resistors.');
    }

    List<double> resistors = [];
    List<String> resistorSymbols = [];
    for (var variable in widget.formula.variables) {
      if (variable.symbol.startsWith('R') && variable.symbol != 'Rtotal') {
        if (_values[variable.symbol] == null) {
          throw Exception('Missing value for ${variable.symbol}');
        }
        resistors.add(_values[variable.symbol]!);
        resistorSymbols.add(variable.symbol);
      }
    }

    double rTotal = resistors.reduce((a, b) => a + b);

    List<CalculationStep> steps = [
      const CalculationStep(
        description: 'Formula for resistors in series',
        formula: 'R_total = R_1 + R_2 + ... + R_n',
      ),
      CalculationStep(
        description: 'Substitute values',
        formula: 'R_total = ${resistorSymbols.join(' + ')}',
        substitution: 'R_total = ${resistors.join(' + ')}',
      ),
      CalculationStep(
        description: 'Calculate',
        formula: 'R_total = $rTotal Ω',
        result: '$rTotal Ω',
      ),
    ];

    final variable = widget.formula.variables
        .firstWhere((v) => v.symbol == unknown);

    return SolverResult(
      variable: unknown,
      value: rTotal,
      unit: variable.unit,
      steps: steps,
    );
  }

  SolverResult _solveParallelResistors(String unknown) {
    if (unknown != 'Rtotal') {
      throw Exception('Only Rtotal can be calculated for parallel resistors.');
    }

    List<double> resistors = [];
    List<String> resistorSymbols = [];
    for (var variable in widget.formula.variables) {
      if (variable.symbol.startsWith('R') && variable.symbol != 'Rtotal') {
        if (_values[variable.symbol] == null) {
          throw Exception('Missing value for ${variable.symbol}');
        }
        resistors.add(_values[variable.symbol]!);
        resistorSymbols.add(variable.symbol);
      }
    }

    double inverseSum = resistors.map((r) => 1 / r).reduce((a, b) => a + b);
    double rTotal = 1 / inverseSum;

    List<CalculationStep> steps = [
      const CalculationStep(
        description: 'Formula for resistors in parallel',
        formula: '1 / R_total = 1 / R_1 + 1 / R_2 + ... + 1 / R_n',
      ),
      CalculationStep(
        description: 'Substitute values',
        formula: '1 / R_total = ${resistorSymbols.map((s) => '1 / $s').join(' + ')}',
        substitution: '1 / R_total = ${resistors.map((r) => '1 / $r').join(' + ')}',
      ),
      CalculationStep(
        description: 'Calculate sum of inverses',
        formula: '1 / R_total = ${resistors.map((r) => (1 / r).toStringAsFixed(4)).join(' + ')} = ${inverseSum.toStringAsFixed(4)}',
        result: '${inverseSum.toStringAsFixed(4)}',
      ),
      CalculationStep(
        description: 'Solve for R_total',
        formula: 'R_total = 1 / ${inverseSum.toStringAsFixed(4)}',
        substitution: 'R_total = 1 / ${inverseSum.toStringAsFixed(4)}',
        result: '$rTotal Ω',
      ),
    ];

    final variable = widget.formula.variables
        .firstWhere((v) => v.symbol == unknown);

    return SolverResult(
      variable: unknown,
      value: rTotal,
      unit: variable.unit,
      steps: steps,
    );
  }

  SolverResult _solveCapacitorEnergy(String unknown) {
    final E = _values['E'];
    final C = _values['C'];
    final V = _values['V'];

    double result;
    List<CalculationStep> steps = [];
    String formulaUsed;
    String substitutionUsed;

    if (unknown == 'E') {
      result = 0.5 * C! * math.pow(V!, 2);
      formulaUsed = 'E = ½CV²';
      substitutionUsed = 'E = 0.5 × $C × ${V}²';
      steps = [
        CalculationStep(
          description: 'Formula for energy stored in a capacitor',
          formula: formulaUsed,
        ),
        CalculationStep(
          description: 'Substitute values',
          formula: formulaUsed,
          substitution: substitutionUsed,
        ),
        CalculationStep(
          description: 'Calculate',
          formula: 'E = $result J',
          result: '$result J',
        ),
      ];
    } else if (unknown == 'C') {
      result = (2 * E!) / math.pow(V!, 2);
      formulaUsed = 'E = ½CV²';
      substitutionUsed = 'C = (2 × $E) / (${V}²)';
      steps = [
        CalculationStep(
          description: 'Formula for energy stored in a capacitor',
          formula: formulaUsed,
        ),
        const CalculationStep(
          description: 'Solve for C',
          formula: 'C = 2E / V²',
        ),
        CalculationStep(
          description: 'Substitute values',
          formula: 'C = 2E / V²',
          substitution: substitutionUsed,
        ),
        CalculationStep(
          description: 'Calculate',
          formula: 'C = $result F',
          result: '$result F',
        ),
      ];
    } else {
      // unknown == 'V'
      result = math.sqrt((2 * E!) / C!);
      formulaUsed = 'E = ½CV²';
      substitutionUsed = 'V = √((2 × $E) / $C)';
      steps = [
        CalculationStep(
          description: 'Formula for energy stored in a capacitor',
          formula: formulaUsed,
        ),
        const CalculationStep(
          description: 'Solve for V',
          formula: 'V = √(2E / C)',
        ),
        CalculationStep(
          description: 'Substitute values',
          formula: 'V = √(2E / C)',
          substitution: substitutionUsed,
        ),
        CalculationStep(
          description: 'Calculate',
          formula: 'V = $result V',
          result: '$result V',
        ),
      ];
    }

    final variable =
        widget.formula.variables.firstWhere((v) => v.symbol == unknown);

    return SolverResult(
      variable: unknown,
      value: result,
      unit: variable.unit,
      steps: steps,
    );
  }

  SolverResult _solveInductorReactance(String unknown) {
    final XL = _values['XL'];
    final f = _values['f'];
    final L = _values['L'];
    final pi = math.pi;

    double result;
    List<CalculationStep> steps = [];
    String formulaUsed;
    String substitutionUsed;

    if (unknown == 'XL') {
      result = 2 * pi * f! * L!;
      formulaUsed = 'XL = 2πfL';
      substitutionUsed = 'XL = 2 × ${pi.toStringAsFixed(4)} × $f × $L';
      steps = [
        CalculationStep(
          description: 'Formula for Inductive Reactance',
          formula: formulaUsed,
        ),
        CalculationStep(
          description: 'Substitute values',
          formula: formulaUsed,
          substitution: substitutionUsed,
        ),
        CalculationStep(
          description: 'Calculate',
          formula: 'XL = $result Ω',
          result: '$result Ω',
        ),
      ];
    } else if (unknown == 'f') {
      result = XL! / (2 * pi * L!);
      formulaUsed = 'XL = 2πfL';
      substitutionUsed = 'f = $XL / (2 × ${pi.toStringAsFixed(4)} × $L)';
      steps = [
        CalculationStep(
          description: 'Formula for Inductive Reactance',
          formula: formulaUsed,
        ),
        const CalculationStep(
          description: 'Solve for f',
          formula: 'f = XL / (2πL)',
        ),
        CalculationStep(
          description: 'Substitute values',
          formula: 'f = XL / (2πL)',
          substitution: substitutionUsed,
        ),
        CalculationStep(
          description: 'Calculate',
          formula: 'f = $result Hz',
          result: '$result Hz',
        ),
      ];
    } else {
      // unknown == 'L'
      result = XL! / (2 * pi * f!);
      formulaUsed = 'XL = 2πfL';
      substitutionUsed = 'L = $XL / (2 × ${pi.toStringAsFixed(4)} × $f)';
      steps = [
        CalculationStep(
          description: 'Formula for Inductive Reactance',
          formula: formulaUsed,
        ),
        const CalculationStep(
          description: 'Solve for L',
          formula: 'L = XL / (2πf)',
        ),
        CalculationStep(
          description: 'Substitute values',
          formula: 'L = XL / (2πf)',
          substitution: substitutionUsed,
        ),
        CalculationStep(
          description: 'Calculate',
          formula: 'L = $result H',
          result: '$result H',
        ),
      ];
    }

    final variable =
        widget.formula.variables.firstWhere((v) => v.symbol == unknown);

    return SolverResult(
      variable: unknown,
      value: result,
      unit: variable.unit,
      steps: steps,
    );
  }}
