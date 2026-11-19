import '../models/task.dart';

class ProgressService {
  double calculateProgress(List<Task> tasks) {
    if (tasks.isEmpty) return 0;

    final completedTasks =
        tasks.where((task) => task.isCompleted).length;

    return (completedTasks / tasks.length) * 100;
  }

  int countCompletedTasks(List<Task> tasks) {
    return tasks.where((task) => task.isCompleted).length;
  }

  int countPendingTasks(List<Task> tasks) {
    return tasks.where((task) => !task.isCompleted).length;
  }

  List<Task> getOverdueTasks(List<Task> tasks) {
    return tasks.where((task) => task.isOverdue).toList();
  }
}