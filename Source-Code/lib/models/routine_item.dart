class RoutineItem {
  const RoutineItem({
    required this.id,
    required this.title,
    required this.category,
    required this.timeLabel,
    this.isCompleted = false,
  });

  final String id;
  final String title;
  final String category;
  final String timeLabel;
  final bool isCompleted;

  RoutineItem copyWith({
    String? id,
    String? title,
    String? category,
    String? timeLabel,
    bool? isCompleted,
  }) {
    return RoutineItem(
      id: id ?? this.id,
      title: title ?? this.title,
      category: category ?? this.category,
      timeLabel: timeLabel ?? this.timeLabel,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}
