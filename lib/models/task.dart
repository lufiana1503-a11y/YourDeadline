class TaskItem {
  final String id;
  final String title;
  final String category;
  final DateTime deadline;
  bool isCompleted;

  TaskItem({
    required this.id,
    required this.title,
    required this.category,
    required this.deadline,
    this.isCompleted = false,
  });
}