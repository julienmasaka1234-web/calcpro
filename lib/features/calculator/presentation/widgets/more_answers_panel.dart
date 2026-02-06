// features/calculator/presentation/widgets/more_answers_panel.dart
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../../core/utils/math_parser.dart';

class MoreAnswersPanel extends StatefulWidget {
  final String expression;
  final String result;

  const MoreAnswersPanel({
    super.key,
    required this.expression,
    required this.result,
  });

  @override
  State<MoreAnswersPanel> createState() => _MoreAnswersPanelState();
}

class _MoreAnswersPanelState extends State<MoreAnswersPanel> {
  List<String> alternativeForms = [];
  List<FlSpot> _graphSpots = [];
  bool showGraph = false;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadAllData();
  }

  Future<void> _loadAllData() async {
    try {
      final parser = MathParser();
      final forms = parser.generateAlternativeForms(widget.result);
      
      final hasVariable = widget.expression.contains('x');
      
      List<FlSpot> spots = [];
      if (hasVariable) {
        spots = parser.evaluateForGraphing(
          widget.expression,
          xMin: -10,
          xMax: 10,
          step: 0.1, // Finer step for better graph
        ).map((entry) => FlSpot(entry.key, entry.value)).toList();
      }

      setState(() {
        alternativeForms = forms;
        showGraph = hasVariable;
        _graphSpots = spots;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        border: Border(
          top: BorderSide(color: theme.dividerColor, width: 2),
        ),
      ),
      child: isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Alternative Forms',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                
                // Alternative forms
                if (alternativeForms.isNotEmpty)
                  ...alternativeForms.map((form) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Text(
                      form,
                      style: theme.textTheme.bodyLarge,
                    ),
                  ))
                else
                  Text(
                    'No alternative forms available',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontStyle: FontStyle.italic,
                      color: theme.textTheme.bodySmall?.color,
                    ),
                  ),
                
                // Graph section
                if (showGraph) ...[
                  const SizedBox(height: 16),
                  const Divider(),
                  const SizedBox(height: 16),
                  Text(
                    'Function Graph',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    height: 200,
                    child: _buildGraph(theme),
                  ),
                ],
              ],
            ),
    );
  }

  Widget _buildGraph(ThemeData theme) {
    if (_graphSpots.isEmpty) {
      return Center(
        child: Text(
          'Unable to generate graph for this function',
          style: theme.textTheme.bodyMedium,
        ),
      );
    }

    // Determine min/max Y for the graph dynamically
    double minY = _graphSpots.map((spot) => spot.y).reduce((a, b) => a < b ? a : b);
    double maxY = _graphSpots.map((spot) => spot.y).reduce((a, b) => a > b ? a : b);

    // Add some padding to min/max Y
    minY = (minY - (maxY - minY) * 0.1).floorToDouble();
    maxY = (maxY + (maxY - minY) * 0.1).ceilToDouble();
    
    // Ensure minX and maxX are consistent with evaluation range
    double minX = _graphSpots.map((spot) => spot.x).reduce((a, b) => a < b ? a : b);
    double maxX = _graphSpots.map((spot) => spot.x).reduce((a, b) => a > b ? a : b);

    return LineChart(
      LineChartData(
        gridData: FlGridData(
          show: true,
          drawVerticalLine: true,
          getDrawingHorizontalLine: (value) {
            return FlLine(
              color: theme.dividerColor,
              strokeWidth: 1,
            );
          },
          getDrawingVerticalLine: (value) {
            return FlLine(
              color: theme.dividerColor,
              strokeWidth: 1,
            );
          },
        ),
        titlesData: FlTitlesData(
          show: true,
          rightTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          topTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 30,
              getTitlesWidget: (value, meta) {
                return Text(
                  value.toInt().toString(),
                  style: theme.textTheme.bodySmall,
                );
              },
            ),
          ),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 40,
              getTitlesWidget: (value, meta) {
                return Text(
                  value.toInt().toString(),
                  style: theme.textTheme.bodySmall,
                );
              },
            ),
          ),
        ),
        borderData: FlBorderData(
          show: true,
          border: Border.all(color: theme.dividerColor),
        ),
        lineBarsData: [
          LineChartBarData(
            spots: _graphSpots,
            isCurved: true,
            color: theme.colorScheme.primary,
            barWidth: 3,
            isStrokeCapRound: true,
            dotData: const FlDotData(show: false),
            belowBarData: BarAreaData(
              show: true,
              color: theme.colorScheme.primary.withOpacity(0.1),
            ),
          ),
        ],
        minX: minX,
        maxX: maxX,
        minY: minY,
        maxY: maxY,
      ),
    );
  }
}