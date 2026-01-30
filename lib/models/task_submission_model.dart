class TaskSubmission {
  final String id;
  final String taskId;
  final String userId;
  final DateTime submittedAt;

  TaskSubmission({
    required this.id,
    required this.taskId,
    required this.userId,
    required this.submittedAt,
  });

  factory TaskSubmission.fromJson(Map<String, dynamic> json) {
    return TaskSubmission(
      id: json['id'],
      taskId: json['task_id'],
      userId: json['user_id'],
      submittedAt: DateTime.parse(json['submitted_at']),
    );
  }
}
