import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:learn_flutter/widgets/metric_card.dart';

void main() {
  testWidgets('shows the title in upper case and the value', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: MetricCard(title: 'Progress', value: '42%'),
        ),
      ),
    );

    expect(find.text('PROGRESS'), findsOneWidget);
    expect(find.text('42%'), findsOneWidget);
    expect(find.byIcon(Icons.bolt), findsOneWidget);
  });
}
