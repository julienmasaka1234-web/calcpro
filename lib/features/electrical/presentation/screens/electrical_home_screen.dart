// features/electrical/presentation/screens/electrical_home_screen.dart
import 'package:flutter/material.dart';
import '../../data/models/electrical_formulas_data.dart';
import 'solver_detail_screen.dart';

class ElectricalHomeScreen extends StatelessWidget {
  const ElectricalHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = ElectricalFormulasData.getCategories();
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Electrical Engineering'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          final formulas = ElectricalFormulasData.getFormulasByCategory(category);

          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            child: ExpansionTile(
              title: Text(
                category.split(' / ')[0],
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(
                '${formulas.length} solver${formulas.length > 1 ? 's' : ''}',
                style: theme.textTheme.bodySmall,
              ),
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  _getCategoryIcon(index),
                  color: theme.colorScheme.primary,
                ),
              ),
              children: formulas.map((formula) {
                return ListTile(
                  title: Text(formula.name.split(' / ')[0]),
                  subtitle: Text(
                    formula.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => SolverDetailScreen(
                          formula: formula,
                        ),
                      ),
                    );
                  },
                );
              }).toList(),
            ),
          );
        },
      ),
    );
  }

  IconData _getCategoryIcon(int index) {
    switch (index) {
      case 0:
        return Icons.bolt;
      case 1:
        return Icons.memory;
      case 2:
        return Icons.settings_input_component;
      case 3:
        return Icons.precision_manufacturing;
      default:
        return Icons.electric_bolt;
    }
  }
}