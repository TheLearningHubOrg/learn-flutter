import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:learn_flutter/app.dart';
import 'package:learn_flutter/models/roadmap_stage.dart';

void main() {
  const stages = [
    RoadmapStage(number: 1, title: 'Alpha', focus: 'first'),
    RoadmapStage(number: 2, title: 'Beta', focus: 'second'),
    RoadmapStage(number: 3, title: 'Gamma', focus: 'third'),
    RoadmapStage(number: 4, title: 'Delta', focus: 'fourth'),
  ];

  testWidgets('ticking a stage updates the shared metrics', (tester) async {
    await tester.pumpWidget(const LearnFlutterApp(initialStages: stages));

    expect(find.text('0 / 4'), findsOneWidget);
    expect(find.text('0%'), findsOneWidget);

    final beta = find.text('Stage 2: Beta');
    await tester.scrollUntilVisible(beta, 200);
    await tester.tap(beta);
    await tester.pump();

    // The metric cards may have scrolled out of the lazily built ListView;
    // scrolling back rebuilds them with the new values.
    await tester.scrollUntilVisible(find.text('1 / 4'), -200);
    expect(find.text('1 / 4'), findsOneWidget);
    expect(find.text('25%'), findsOneWidget);
  });

  testWidgets('the reset action clears progress', (tester) async {
    await tester.pumpWidget(const LearnFlutterApp(initialStages: stages));

    final alpha = find.text('Stage 1: Alpha');
    await tester.scrollUntilVisible(alpha, 200);
    await tester.tap(alpha);
    await tester.pump();
    await tester.scrollUntilVisible(find.text('25%'), -200);
    expect(find.text('25%'), findsOneWidget);

    await tester.tap(find.byTooltip('Reset progress'));
    await tester.pump();
    expect(find.text('0%'), findsOneWidget);
  });

  testWidgets('the default app starts with seven open stages', (tester) async {
    await tester.pumpWidget(const LearnFlutterApp());

    expect(find.text('0 / 7'), findsOneWidget);
    expect(find.byType(CheckboxListTile), findsWidgets);
  });
}
