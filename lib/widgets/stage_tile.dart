import 'package:flutter/material.dart';
import 'package:learn_flutter/models/roadmap_stage.dart';

/// Data in through the constructor, events out through [onChanged].
/// The tile does not know where the state lives.
class StageTile extends StatelessWidget {
  const StageTile({super.key, required this.stage, required this.onChanged});

  final RoadmapStage stage;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: CheckboxListTile(
        value: stage.completed,
        onChanged: (value) => onChanged(value ?? false),
        title: Text('Stage ${stage.number}: ${stage.title}'),
        subtitle: Text(stage.focus),
      ),
    );
  }
}
