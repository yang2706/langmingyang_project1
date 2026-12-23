import 'package:task_management/models/task.dart';
import 'package:task_management/services/project_service.dart';

class TaskService {
  final ProjectService projectService;
  final List<Task> _tasks;

  TaskService({required this.projectService})
      : _tasks = projectService.projects.isEmpty
            ? []
            : [
                Task(
                  projectID: projectService.projects.first.projectID,
                  taskName: 'Design UI',
                  taskStatus: TaskStatus.Todo,
                  taskDateline: DateTime.now(),
                ),
              ];

  List<Task> get tasks => List.unmodifiable(_tasks);

  // Add task
  void addTask (Task task){
    _tasks.add(task);
  }

  // Get tasks belonging to a specific project
  List<Task> getTaskByProjectId(String projectID) {
    return List.unmodifiable(
      _tasks.where(
        (task) => task.projectID == projectID,
      ),
    );
  }

  // Get task by ID
  Task? getTaskById(String taskID) {
    for (final task in _tasks) {
      if (task.taskID == taskID) {
        return task;
      }
    }
    return null;
  }

   // Update task
   void updateTask(Task updatedTask) {
    final index = _tasks.indexWhere(
      (task) => task.taskID == updatedTask.taskID,
    );

    if (index != -1) {
      _tasks[index] = updatedTask;
    }
  }

   // Delete task
  void deleteTask(String taskID) {
    _tasks.removeWhere(
      (task) => task.taskID == taskID,
    );
  }

   // Delete all tasks belonging to a project
  void deleteTasksByProject(String projectId) {
    _tasks.removeWhere(
      (task) => task.projectID == projectId,
    );
  }

} //class

