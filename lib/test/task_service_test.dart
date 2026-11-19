import 'package:flutter_test/flutter_test.dart';

import 'package:task_management/models/project.dart';
import 'package:task_management/models/task.dart';
import 'package:task_management/services/project_service.dart';
import 'package:task_management/services/task_service.dart';

void main() {
  late ProjectService projectService;
  late TaskService taskService;

  setUp(() {
    projectService = ProjectService();
    taskService = TaskService(
      projectService: projectService,
    );

    projectService.createProject(
      Project(
        id: 'p1',
        title: 'DevPlan',
        description: 'Project management app',
        categoryId: 'c1',
        createdAt: DateTime(2026, 11, 19),
      ),
    );
  });

  Task createSampleTask() {
    return Task(
      id: 't1',
      projectId: 'p1',
      title: 'Create Login Screen',
      description: 'Design the login screen',
      createdAt: DateTime(2026, 11, 19),
    );
  }

  group('TaskService Tests', () {
    test('Should create task', () {
      taskService.createTask(createSampleTask());

      expect(taskService.tasks.length, 1);
    });

    test('Should reject empty task title', () {
      final task = createSampleTask().copyWith(title: ' ');

      expect(
        () => taskService.createTask(task),
        throwsArgumentError,
      );
    });

    test('Should reject task with invalid project ID', () {
      final task = Task(
        id: 't2',
        projectId: 'unknown',
        title: 'Test Task',
        description: 'Testing',
        createdAt: DateTime.now(),
      );

      expect(
        () => taskService.createTask(task),
        throwsException,
      );
    });

    test('Should get tasks by project', () {
      taskService.createTask(createSampleTask());

      final result = taskService.getTasksByProject('p1');

      expect(result.length, 1);
      expect(result.first.projectId, 'p1');
    });

    test('Should update task status', () {
      taskService.createTask(createSampleTask());

      final updated = createSampleTask().copyWith(
        status: TaskStatus.completed,
      );

      taskService.updateTask(updated);

      expect(
        taskService.tasks.first.status,
        TaskStatus.completed,
      );
    });

    test('Should get completed tasks', () {
      taskService.createTask(
        createSampleTask().copyWith(
          status: TaskStatus.completed,
        ),
      );

      expect(taskService.getCompletedTasks().length, 1);
    });

    test('Should delete task', () {
      taskService.createTask(createSampleTask());

      taskService.deleteTask('t1');

      expect(taskService.tasks, isEmpty);
    });

    test('Should reject deleting nonexistent task', () {
      expect(
        () => taskService.deleteTask('unknown'),
        throwsException,
      );
    });
  });
}