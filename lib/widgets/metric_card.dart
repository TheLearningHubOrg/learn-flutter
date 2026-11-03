import 'package:flutter/material.dart';

/// A labelled number. A pure function of its constructor arguments.
class MetricCard extends StatelessWidget {
  const MetricCard({
    super.key,
    required this.title,
    required this.value,
    this.icon = Icons.bolt,
  });

  final String title;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 8,
          children: [
            Row(
              spacing: 6,
              children: [
                Icon(icon, size: 18, color: colors.primary),
                Text(title.toUpperCase(), style: text.labelMedium),
              ],
            ),
            Text(
              value,
              style: text.headlineMedium?.copyWith(color: colors.primary),
            ),
          ],
        ),
      ),
    );
  }
}
