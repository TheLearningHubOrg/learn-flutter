import 'package:flutter_test/flutter_test.dart';
import 'package:learn_flutter/models/roadmap_stage.dart';

void main() {
  const stage = RoadmapStage(number: 1, title: 'Basics', focus: 'Widgets');

  test('copyWith changes only the completed flag', () {
    final done = stage.copyWith(completed: true);

    expect(done.completed, isTrue);
    expect(done.number, stage.number);
    expect(done.title, stage.title);
    expect(stage.completed, isFalse, reason: 'the original is untouched');
  });

  test('copyWith without arguments returns an equal value', () {
    expect(stage.copyWith(), stage);
    expect(stage.copyWith().hashCode, stage.hashCode);
  });

  test('stages with different flags are not equal', () {
    expect(stage.copyWith(completed: true), isNot(stage));
  });
}
