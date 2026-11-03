import 'package:flutter_test/flutter_test.dart';
import 'package:learn_flutter/models/roadmap_stage.dart';
import 'package:learn_flutter/state/progress_controller.dart';

void main() {
  late ProgressController controller;
  late int notifications;

  setUp(() {
    controller = ProgressController(const [
      RoadmapStage(number: 1, title: 'A', focus: 'a'),
      RoadmapStage(number: 2, title: 'B', focus: 'b'),
      RoadmapStage(number: 3, title: 'C', focus: 'c'),
    ]);
    notifications = 0;
    controller.addListener(() => notifications++);
  });

  tearDown(() => controller.dispose());

  test('starts with nothing completed', () {
    expect(controller.completedCount, 0);
    expect(controller.percent, 0);
  });

  test('setCompleted updates counts and notifies once', () {
    controller.setCompleted(2, completed: true);

    expect(controller.completedCount, 1);
    expect(controller.percent, 33);
    expect(notifications, 1);
  });

  test('a no-op update does not notify', () {
    controller.setCompleted(1, completed: false);
    expect(notifications, 0);
  });

  test('the exposed list cannot be mutated from outside', () {
    expect(
      () => controller.stages.add(
        const RoadmapStage(number: 9, title: 'X', focus: 'x'),
      ),
      throwsUnsupportedError,
    );
  });

  test('unknown stage numbers are rejected', () {
    expect(
      () => controller.setCompleted(42, completed: true),
      throwsArgumentError,
    );
  });

  test('resetAll clears every stage', () {
    controller
      ..setCompleted(1, completed: true)
      ..setCompleted(3, completed: true)
      ..resetAll();

    expect(controller.completedCount, 0);
    expect(notifications, 3);
  });

  test('an empty roadmap reports 0 percent', () {
    final empty = ProgressController(const []);
    addTearDown(empty.dispose);
    expect(empty.percent, 0);
  });
}
