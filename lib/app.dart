import 'package:flutter/material.dart';
import 'package:learn_flutter/data/curriculum.dart';
import 'package:learn_flutter/models/roadmap_stage.dart';
import 'package:learn_flutter/screens/home_page.dart';
import 'package:learn_flutter/state/progress_controller.dart';
import 'package:learn_flutter/state/progress_scope.dart';

/// Root widget. It owns the [ProgressController] so the controller lives as
/// long as the app and is disposed with it.
class LearnFlutterApp extends StatefulWidget {
  const LearnFlutterApp({super.key, this.initialStages = curriculum});

  /// Tests pass their own list here instead of mocking anything.
  final List<RoadmapStage> initialStages;

  @override
  State<LearnFlutterApp> createState() => _LearnFlutterAppState();
}

class _LearnFlutterAppState extends State<LearnFlutterApp> {
  late final ProgressController _progress = ProgressController(
    widget.initialStages,
  );

  @override
  void dispose() {
    _progress.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const seed = Color(0xFF02569B);
    return ProgressScope(
      controller: _progress,
      child: MaterialApp(
        title: 'Learn Flutter',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorSchemeSeed: seed),
        darkTheme: ThemeData(
          colorSchemeSeed: seed,
          brightness: Brightness.dark,
        ),
        home: const HomePage(),
      ),
    );
  }
}
