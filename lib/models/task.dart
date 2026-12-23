import 'package:uuid/uuid.dart';

const uuid = Uuid();

enum TaskStatus {
  Todo,
  InProgress,
  Completed,
}

class Task {
  final String taskID;
  final String projectID;
  final String taskName;
  final TaskStatus taskStatus;
  final DateTime taskDateline;

  Task({
    String? taskID,
  required this.projectID,
  required this.taskName,
  required this.taskStatus,
  required this.taskDateline,
  }) : taskID = taskID ?? uuid.v4();
}
