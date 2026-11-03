import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:learn_flutter/widgets/counter_panel.dart';

void main() {
  Future<void> pumpPanel(WidgetTester tester, {int initial = 0}) {
    return tester.pumpWidget(
      MaterialApp(
        home: Scaffold(body: CounterPanel(initial: initial)),
      ),
    );
  }

  String counterText(WidgetTester tester) {
    final text = tester.widget<Text>(
      find.byKey(const ValueKey('counter-value')),
    );
    return text.data!;
  }

  testWidgets('increment and decrement rebuild the count', (tester) async {
    await pumpPanel(tester);
    expect(counterText(tester), '0');

    await tester.tap(find.byKey(const ValueKey('increment')));
    await tester.tap(find.byKey(const ValueKey('increment')));
    // A tap only marks the State dirty; pump() runs the frame that rebuilds.
    await tester.pump();
    expect(counterText(tester), '2');

    await tester.tap(find.byKey(const ValueKey('decrement')));
    await tester.pump();
    expect(counterText(tester), '1');
  });

  testWidgets('reset clears the count and then disables itself', (
    tester,
  ) async {
    await pumpPanel(tester, initial: 5);
    expect(counterText(tester), '5');

    await tester.tap(find.byKey(const ValueKey('reset')));
    await tester.pump();
    expect(counterText(tester), '0');

    final reset = tester.widget<OutlinedButton>(
      find.byKey(const ValueKey('reset')),
    );
    expect(reset.onPressed, isNull);
  });
}
