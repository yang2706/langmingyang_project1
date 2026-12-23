
import 'package:flutter/material.dart';
import 'package:task_management/services/project_service.dart';
import 'package:task_management/services/task_service.dart';
import 'package:task_management/ui/project/project_screen.dart';

void main() {
  final projectService = ProjectService();

  final taskService = TaskService(
    projectService: projectService,
  );

  runApp(
    DevPlanApp(
      projectService: projectService,
      taskService: taskService,
    ),
  );
}

class DevPlanApp extends StatelessWidget {
  final ProjectService projectService;
  final TaskService taskService;

  const DevPlanApp({
    super.key,
    required this.projectService,
    required this.taskService,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'DevPlan',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: ProjectScreen(
        projectService: projectService,
        taskService: taskService,
      ),
    );
  }
}
