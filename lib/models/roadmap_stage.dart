/// One stage of the learning roadmap.
///
/// The class is immutable. A change produces a new instance through
/// [copyWith], so a widget can compare the old and new value and tests can
/// use `==` directly.
class RoadmapStage {
  const RoadmapStage({
    required this.number,
    required this.title,
    required this.focus,
    this.completed = false,
  });

  final int number;
  final String title;
  final String focus;
  final bool completed;

  RoadmapStage copyWith({bool? completed}) {
    return RoadmapStage(
      number: number,
      title: title,
      focus: focus,
      completed: completed ?? this.completed,
    );
  }

  @override
  bool operator ==(Object other) {
    return other is RoadmapStage &&
        other.number == number &&
        other.title == title &&
        other.focus == focus &&
        other.completed == completed;
  }

  @override
  int get hashCode => Object.hash(number, title, focus, completed);

  @override
  String toString() => 'RoadmapStage($number, $title, completed: $completed)';
}
