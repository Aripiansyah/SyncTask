class TaskModel {
  final String id;
  final String title;
  final String? description;
  final DateTime? deadline;
  final bool isDone;

  TaskModel({
    required this.id,
    required this.title,
    this.description,
    this.deadline,
    required this.isDone,
  });

  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      deadline: json['deadline'] != null
          ? DateTime.parse(json['deadline'])
          : null,
      isDone: json['is_done'] ?? false,
    );
  }
}
