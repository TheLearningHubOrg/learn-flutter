import 'package:learn_flutter/models/roadmap_stage.dart';

/// The seven stages of the guide. `const` objects are canonicalised by the
/// compiler, so this list costs nothing to pass around.
const List<RoadmapStage> curriculum = [
  RoadmapStage(
    number: 1,
    title: 'Toolchain & Rendering Model',
    focus: 'flutter create, hot reload, Widget / Element / RenderObject trees',
  ),
  RoadmapStage(
    number: 2,
    title: 'Widgets, Layout & Composition',
    focus: 'Constraints go down, sizes go up, Row / Column / Stack, callbacks',
  ),
  RoadmapStage(
    number: 3,
    title: 'State & Reactivity',
    focus: 'setState, keys, InheritedWidget, ChangeNotifier, ValueNotifier',
  ),
  RoadmapStage(
    number: 4,
    title: 'Navigation, Async & Dependency Injection',
    focus: 'go_router, FutureBuilder, StreamBuilder, Riverpod / Provider',
  ),
  RoadmapStage(
    number: 5,
    title: 'Forms, HTTP & Testing',
    focus: 'Form validation, package:http, JSON, widget and golden tests',
  ),
  RoadmapStage(
    number: 6,
    title: 'Performance, Accessibility & Release',
    focus: 'DevTools, Impeller, Semantics, flavors, store and web builds',
  ),
  RoadmapStage(
    number: 7,
    title: 'Staff Interview Handbook',
    focus: 'Internals, failure modes, architecture trade-offs',
  ),
];
