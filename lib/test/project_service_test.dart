import 'package:flutter_test/flutter_test.dart';

import 'package:task_management/models/project.dart';
import 'package:task_management/services/project_service.dart';

void main() {
  late ProjectService service;

  setUp(() {
    service = ProjectService();
  });

  Project createSampleProject() {
    return Project(
      id: 'p1',
      title: 'Flutter App',
      description: 'Build a Flutter application',
      categoryId: 'c1',
      createdAt: DateTime(2026, 11, 19),
    );
  }

  group('ProjectService Tests', () {
    test('Should create a project', () {
      final project = createSampleProject();

      service.createProject(project);

      expect(service.projects.length, 1);
      expect(service.projects.first.title, 'Flutter App');
    });

    test('Should reject empty project title', () {
      final project = createSampleProject().copyWith(title: ' ');

      expect(
        () => service.createProject(project),
        throwsArgumentError,
      );
    });

    test('Should get project by ID', () {
      service.createProject(createSampleProject());

      final result = service.getProjectById('p1');

      expect(result, isNotNull);
      expect(result!.id, 'p1');
    });

    test('Should return null for unknown project', () {
      expect(service.getProjectById('unknown'), isNull);
    });

    test('Should update project', () {
      service.createProject(createSampleProject());

      final updated = createSampleProject().copyWith(
        title: 'Updated Flutter App',
      );

      service.updateProject(updated);

      expect(service.projects.first.title, 'Updated Flutter App');
    });

    test('Should delete project', () {
      service.createProject(createSampleProject());

      service.deleteProject('p1');

      expect(service.projects, isEmpty);
    });

    test('Should reject deleting nonexistent project', () {
      expect(
        () => service.deleteProject('unknown'),
        throwsException,
      );
    });
  });
}