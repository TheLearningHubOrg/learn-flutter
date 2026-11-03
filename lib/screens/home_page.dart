import 'package:flutter/material.dart';
import 'package:learn_flutter/state/progress_scope.dart';
import 'package:learn_flutter/widgets/counter_panel.dart';
import 'package:learn_flutter/widgets/metric_card.dart';
import 'package:learn_flutter/widgets/stage_tile.dart';

/// The only screen. It reads shared state from [ProgressScope] and passes
/// plain values and callbacks down to stateless children.
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  /// Width at which the two metric cards sit side by side.
  static const double wideBreakpoint = 600;

  @override
  Widget build(BuildContext context) {
    final progress = ProgressScope.of(context);
    final stages = progress.stages;

    final metrics = [
      MetricCard(
        title: 'Completed',
        value: '${progress.completedCount} / ${stages.length}',
        icon: Icons.checklist,
      ),
      MetricCard(
        title: 'Progress',
        value: '${progress.percent}%',
        icon: Icons.trending_up,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Learn Flutter'),
        actions: [
          IconButton(
            tooltip: 'Reset progress',
            icon: const Icon(Icons.restart_alt),
            onPressed: progress.completedCount == 0 ? null : progress.resetAll,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // LayoutBuilder hands us the constraints our parent imposed, so
          // the layout adapts to the space we get, not to the screen size.
          LayoutBuilder(
            builder: (context, constraints) {
              if (constraints.maxWidth >= wideBreakpoint) {
                return Row(
                  spacing: 12,
                  children: [for (final card in metrics) Expanded(child: card)],
                );
              }
              return Column(spacing: 12, children: metrics);
            },
          ),
          const SizedBox(height: 16),
          LinearProgressIndicator(
            value: progress.percent / 100,
            semanticsLabel: 'Roadmap progress',
          ),
          const SizedBox(height: 16),
          const CounterPanel(),
          const SizedBox(height: 16),
          Text('Roadmap', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          for (final stage in stages)
            StageTile(
              // A stable key keeps each tile's Element attached to the same
              // stage if the list is ever reordered or filtered.
              key: ValueKey(stage.number),
              stage: stage,
              onChanged: (done) =>
                  progress.setCompleted(stage.number, completed: done),
            ),
        ],
      ),
    );
  }
}
