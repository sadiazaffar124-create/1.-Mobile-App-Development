
class TaskModel {
  String title;
  String description;
  bool isCompleted;
  DateTime? completedAt;

  TaskModel({
    required this.title,
    required this.description,
    this.isCompleted = false,
    DateTime? completedAt,
  }) : completedAt = completedAt;
}
