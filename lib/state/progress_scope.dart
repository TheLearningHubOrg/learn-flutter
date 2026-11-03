import 'package:flutter/widgets.dart';
import 'package:learn_flutter/state/progress_controller.dart';

/// Makes one [ProgressController] reachable from any descendant.
///
/// [InheritedNotifier] listens to the controller. When it notifies, every
/// widget that called [ProgressScope.of] is marked dirty and rebuilds in the
/// next frame. Widgets that never asked are left alone.
class ProgressScope extends InheritedNotifier<ProgressController> {
  const ProgressScope({
    super.key,
    required ProgressController controller,
    required super.child,
  }) : super(notifier: controller);

  static ProgressController of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<ProgressScope>();
    assert(scope != null, 'No ProgressScope found above this widget.');
    return scope!.notifier!;
  }
}
