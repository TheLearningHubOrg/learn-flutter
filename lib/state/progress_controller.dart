import 'package:flutter/foundation.dart';
import 'package:learn_flutter/models/roadmap_stage.dart';

/// Shared, app-wide state: which roadmap stages are complete.
///
/// It holds an unmodifiable list and swaps it for a new one on every change,
/// then calls [notifyListeners]. Anything listening (an `InheritedNotifier`,
/// a `ListenableBuilder`) rebuilds.
class ProgressController extends ChangeNotifier {
  ProgressController(List<RoadmapStage> stages)
    : _stages = List.unmodifiable(stages);

  List<RoadmapStage> _stages;

  List<RoadmapStage> get stages => _stages;

  int get completedCount => _stages.where((s) => s.completed).length;

  /// Whole-number percentage, 0 when there are no stages.
  int get percent {
    if (_stages.isEmpty) return 0;
    return (completedCount * 100 / _stages.length).round();
  }

  void setCompleted(int number, {required bool completed}) {
    final index = _stages.indexWhere((s) => s.number == number);
    if (index == -1) {
      throw ArgumentError.value(number, 'number', 'no stage with this number');
    }
    // Skip no-op updates so listeners do not rebuild for nothing.
    if (_stages[index].completed == completed) return;

    final next = [..._stages];
    next[index] = next[index].copyWith(completed: completed);
    _stages = List.unmodifiable(next);
    notifyListeners();
  }

  void resetAll() {
    if (completedCount == 0) return;
    _stages = List.unmodifiable([
      for (final stage in _stages) stage.copyWith(completed: false),
    ]);
    notifyListeners();
  }
}
