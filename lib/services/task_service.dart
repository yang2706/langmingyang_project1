import '../models/task.dart';
import 'project_service.dart';

class TaskService {
  final List<Task> _tasks = [];
  final ProjectService projectService;

  TaskService({required this.projectService});

  List<Task> get tasks => List.unmodifiable(_tasks);

  Task createTask(Task task) {
    if (task.title.trim().isEmpty) {
      throw ArgumentError('Task title cannot be empty');
    }

    if (projectService.getProjectById(task.projectId) == null) {
      throw Exception('Project does not exist');
    }

    if (_tasks.any((t) => t.id == task.id)) {
      throw ArgumentError('Task already exists');
    }

    _tasks.add(task);
    return task;
  }

  List<Task> getTasksByProject(String projectId) {
    return _tasks
        .where((task) => task.projectId == projectId)
        .toList();
  }

  List<Task> getCompletedTasks() {
    return _tasks.where((task) => task.isCompleted).toList();
  }

  Task updateTask(Task updatedTask) {
    final index = _tasks.indexWhere(
      (task) => task.id == updatedTask.id,
    );

    if (index == -1) {
      throw Exception('Task not found');
    }

    if (updatedTask.title.trim().isEmpty) {
      throw ArgumentError('Task title cannot be empty');
    }

    if (projectService.getProjectById(updatedTask.projectId) == null) {
      throw Exception('Project does not exist');
    }

    _tasks[index] = updatedTask;
    return updatedTask;
  }

  void deleteTask(String id) {
    final index = _tasks.indexWhere((task) => task.id == id);

    if (index == -1) {
      throw Exception('Task not found');
    }

    _tasks.removeAt(index);
  }
}