// features/calculator/presentation/widgets/calculator_display.dart
import 'package:calc_pro/core/enums/angle_unit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'natural_display.dart';
import '../providers/calculator_provider.dart';
import '../../../settings/presentation/providers/settings_provider.dart';
import '../../../../core/enums/calculator_mode.dart';

class CalculatorDisplay extends ConsumerWidget {
  const CalculatorDisplay({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(calculatorProvider);
    final settings = ref.watch(settingsProvider);
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        border: Border.all(
          color: theme.dividerColor,
          width: 2,
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // Status indicators
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Mode indicator
              _buildModeIndicator(state.mode, theme),
              
              // Angle unit
              Text(
                                settings.angleUnit.label,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: theme.textTheme.bodyLarge?.color?.withOpacity(0.7),
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 8),
          
          // History line (previous expression)
          if (state.expressionHistory.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Text(
                state.expressionHistory.last,
                style: theme.textTheme.displayMedium?.copyWith(
                  fontSize: 16,
                  color: theme.textTheme.bodyLarge?.color?.withOpacity(0.5),
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.right,
              ),
            ),
          
          const Divider(height: 8),
          
          // Current expression with Natural Display
          SizedBox(
            height: 80,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              reverse: true,
              child: Align(
                alignment: Alignment.centerRight,
                child: state.expression.isEmpty
                    ? Text(
                        '0',
                        key: const Key('calculatorDisplayResultText'),
                        style: theme.textTheme.displayLarge?.copyWith(
                          color: theme.textTheme.bodyLarge?.color?.withOpacity(0.3),
                        ),
                      )
                    : NaturalDisplay(expression: state.expression),
              ),
            ),
          ),
          
          const Divider(height: 8),
          
          // Result
          Container(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: state.isError
                ? Text(
                    state.errorMessage ?? 'Error',
                    style: theme.textTheme.displayLarge?.copyWith(
                      color: theme.colorScheme.error,
                    ),
                  )
                  : Text(
                      state.result,
                      key: const Key('calculatorDisplayResultText'),
                    style: theme.textTheme.displayLarge,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildModeIndicator(CalculatorMode mode, ThemeData theme) {
    if (mode == CalculatorMode.normal) {
      return const SizedBox.shrink();
    }

    Color color;
    String label;
    
    switch (mode) {
      case CalculatorMode.shift:
        color = Colors.orange;
        label = 'SHIFT';
        break;
      case CalculatorMode.alpha:
        color = Colors.red;
        label = 'ALPHA';
        break;
      default:
        return const SizedBox.shrink();
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.2),
        border: Border.all(color: color, width: 1),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.bold,
          color: color,
        ),
      ),
    );
  }
}