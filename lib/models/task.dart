enum TaskStatus {
  todo,
  inProgress,
  completed,
}


class Task {
  final String id;
  final String projectId;
  final String title;
  final String description;
  final TaskStatus status;
 
  final DateTime createdAt;
  final DateTime? deadline;

  const Task({
    required this.id,
    required this.projectId,
    required this.title,
    required this.description,
    required this.createdAt,
    this.status = TaskStatus.todo,
    
    this.deadline,
  });

  bool get isCompleted => status == TaskStatus.completed;

  bool get isOverdue =>
      deadline != null &&
      deadline!.isBefore(DateTime.now()) &&
      !isCompleted;

  Task copyWith({
    String? title,
    String? description,
    TaskStatus? status,
    DateTime? deadline,
  }) {
    return Task(
      id: id,
      projectId: projectId,
      title: title ?? this.title,
      description: description ?? this.description,
      createdAt: createdAt,
      status: status ?? this.status,
      
      deadline: deadline ?? this.deadline,
    );
  }
}