import 'package:uuid/uuid.dart';

const uuid = Uuid();

enum TaskStatus {
  todo,
  inProgress,
  completed,
}

class Task {
  final String taskID;
  final String projectID;
  final String taskName;
  final TaskStatus taskStatus;
  final DateTime taskDateline;

  Task({
  required this.projectID,
  required this.taskName,
  required this.taskStatus,
  required this.taskDateline,
  }) : taskID = uuid.v4();
}
