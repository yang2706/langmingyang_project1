import '../models/project.dart';

class ProjectService {
  final List<Project> _projects = [];

  List<Project> get projects => List.unmodifiable(_projects);

  Project createProject(Project project) {
    if (project.title.trim().isEmpty) {
      throw ArgumentError('Project title cannot be empty');
    }

    if (_projects.any((p) => p.id == project.id)) {
      throw ArgumentError('Project already exists');
    }

    _projects.add(project);
    return project;
  }

  Project? getProjectById(String id) {
    try {
      return _projects.firstWhere((p) => p.id == id);
    } catch (_) {
      return null;
    }
  }

  Project updateProject(Project updatedProject) {
    final index = _projects.indexWhere(
      (p) => p.id == updatedProject.id,
    );

    if (index == -1) {
      throw Exception('Project not found');
    }

    if (updatedProject.title.trim().isEmpty) {
      throw ArgumentError('Project title cannot be empty');
    }

    _projects[index] = updatedProject;
    return updatedProject;
  }

  void deleteProject(String id) {
    final index = _projects.indexWhere((p) => p.id == id);

    if (index == -1) {
      throw Exception('Project not found');
    }

    _projects.removeAt(index);
  }
}