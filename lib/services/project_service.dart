import 'package:task_management/models/project.dart';

class ProjectService {
  final List<Project> _projects = [];
  List<Project> get projects => List.unmodifiable(_projects);
  void createProject(Project project) {
    _projects.add(project);
  }

  // Get project by ID
  Project? getProjectByID(String projectID) {
    for (final project in _projects) {
      if (project.projectID == projectID) {
        return project;
      }
    }
    return null;
  }

  // Update project
  void updateProject(Project updateProject) {
    final index = _projects.indexWhere(
      (project) => project.projectID == updateProject.projectID,
    );

    if (index != -1) {
      _projects[index] = updateProject;
    }
  }

  //Delete project
  void deleteProject(String projectID) {
    _projects.removeWhere((project) => project.projectID == projectID);
  }
}
