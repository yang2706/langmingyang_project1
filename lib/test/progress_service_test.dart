import 'package:flutter_test/flutter_test.dart';

import 'package:task_management/models/task.dart';
import 'package:task_management/services/progress_service.dart';

void main() {
  late ProgressService service;

  setUp(() {
    service = ProgressService();
  });

  final tasks = [
    Task(
      id: '1',
      projectId: 'p1',
      title: 'Task 1',
      description: '',
      createdAt: DateTime.now(),
      status: TaskStatus.completed,
    ),
    Task(
      id: '2',
      projectId: 'p1',
      title: 'Task 2',
      description: '',
      createdAt: DateTime.now(),
      status: TaskStatus.completed,
    ),
    Task(
      id: '3',
      projectId: 'p1',
      title: 'Task 3',
      description: '',
      createdAt: DateTime.now(),
      status: TaskStatus.todo,
    ),
    Task(
      id: '4',
      projectId: 'p1',
      title: 'Task 4',
      description: '',
      createdAt: DateTime.now(),
      status: TaskStatus.inProgress,
    ),
  ];

  group('ProgressService Tests', () {
    test('Should calculate progress correctly', () {
      expect(service.calculateProgress(tasks), 50);
    });

    test('Should return zero for empty tasks', () {
      expect(service.calculateProgress([]), 0);
    });

    test('Should count completed tasks', () {
      expect(service.countCompletedTasks(tasks), 2);
    });

    test('Should count pending tasks', () {
      expect(service.countPendingTasks(tasks), 2);
    });

    test('Should return overdue tasks', () {
      final overdueTask = Task(
        id: '5',
        projectId: 'p1',
        title: 'Overdue Task',
        description: '',
        createdAt: DateTime.now(),
        deadline: DateTime(2020, 1, 1),
      );

      final result = service.getOverdueTasks([
        ...tasks,
        overdueTask,
      ]);

      expect(result.length, 1);
      expect(result.first.id, '5');
    });
  });
}