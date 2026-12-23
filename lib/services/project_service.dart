import 'package:task_management/models/project.dart';
import 'package:flutter/material.dart';

class ProjectService {
  final List<Project> _projects = [
    Project(projectName: 'Task Management',
    projectDescription: 'I will make this project by flutter',
    projectStatus: ProjectStatus.active,
    projectDateline: DateTime.now())
  ];
    List<Project> get projects => List.unmodifiable(_projects);
  void createProject(Project project){
    _projects.add(project);
  }

  // Get project by ID
  Project? getProjectByID(String projectID) {
    for (final project in _projects){
      if (project.projectID == projectID){
        return project;
      }
    }
    return null;
  }

  // Update project
  void updateProject(Project updateProject){
    final index = _projects.indexWhere(
      (project) => project.projectID == updateProject.projectID,
    );

    if (index != -1){
      _projects[index] = updateProject;
    }

  }

  //Delete project
  void deleteProject(Project projectID){
    _projects.removeWhere(
      (project) => project.projectID == projectID,
    );
  }
}