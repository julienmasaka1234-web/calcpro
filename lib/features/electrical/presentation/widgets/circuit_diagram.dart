import 'package:flutter/material.dart';

class CircuitDiagram extends StatelessWidget {
  final String assetPath;

  const CircuitDiagram({
    super.key,
    required this.assetPath,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Circuit Diagram',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 12),
            Center(
              child: Image.asset(
                assetPath,
                height: 200,
                errorBuilder: (context, error, stackTrace) {
                  // Fallback to a custom drawn diagram
                  return _buildCustomDiagram(context);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCustomDiagram(BuildContext context) {
    // Simple custom diagram using CustomPaint
    // This is a placeholder - actual implementation would draw
    // specific circuits based on the formula type
    return Container(
      height: 200,
      decoration: BoxDecoration(
        border: Border.all(
          color: Theme.of(context).dividerColor,
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      child: CustomPaint(
        painter: SimpleCircuitPainter(),
      ),
    );
  }
}

class SimpleCircuitPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    // Simple circuit representation
    final centerX = size.width / 2;
    final centerY = size.height / 2;
    final radius = size.width * 0.3;

    // Draw a simple loop
    canvas.drawCircle(Offset(centerX, centerY), radius, paint);

    // Draw some basic elements
    // Battery
    canvas.drawLine(
      Offset(centerX - 20, centerY - radius),
      Offset(centerX + 20, centerY - radius),
      paint,
    );

    // Resistor (zigzag)
    final path = Path();
    path.moveTo(centerX + radius, centerY - 20);
    for (int i = 0; i < 4; i++) {
      path.lineTo(centerX + radius + (i % 2 == 0 ? 10 : -10), centerY - 20 + i * 10);
    }
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}