import 'package:flutter/material.dart';

/// Local, ephemeral state: nobody outside this widget needs the count, so
/// it lives in a [State] object and changes through [setState].
class CounterPanel extends StatefulWidget {
  const CounterPanel({super.key, this.initial = 0});

  final int initial;

  @override
  State<CounterPanel> createState() => _CounterPanelState();
}

class _CounterPanelState extends State<CounterPanel> {
  late int _count = widget.initial;

  void _add(int delta) => setState(() => _count += delta);

  void _reset() => setState(() => _count = 0);

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          spacing: 12,
          children: [
            Text('Local state', style: text.titleMedium),
            Text(
              '$_count',
              key: const ValueKey('counter-value'),
              style: text.displaySmall,
            ),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              alignment: WrapAlignment.center,
              children: [
                FilledButton.tonal(
                  key: const ValueKey('decrement'),
                  onPressed: () => _add(-1),
                  child: const Text('Decrement'),
                ),
                OutlinedButton(
                  key: const ValueKey('reset'),
                  onPressed: _count == 0 ? null : _reset,
                  child: const Text('Reset'),
                ),
                FilledButton(
                  key: const ValueKey('increment'),
                  onPressed: () => _add(1),
                  child: const Text('Increment'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
