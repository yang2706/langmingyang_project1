
import 'package:flutter/material.dart';

import 'services/project_service.dart';
import 'services/task_service.dart';
import 'services/progress_service.dart';

void main() {
  final projectService = ProjectService();

  final taskService = TaskService(
    projectService: projectService,
  );

  final progressService = ProgressService();

  runApp(
    DevPlanApp(
      projectService: projectService,
      taskService: taskService,
      progressService: progressService,
    ),
  );
}

class DevPlanApp extends StatelessWidget {
  final ProjectService projectService;
  final TaskService taskService;
  final ProgressService progressService;

  const DevPlanApp({
    super.key,
    required this.projectService,
    required this.taskService,
    required this.progressService,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'DevPlan',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
        ),
        useMaterial3: true,
      ),
      home: HomeScreen(
        projectService: projectService,
        taskService: taskService,
        progressService: progressService,
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  final ProjectService projectService;
  final TaskService taskService;
  final ProgressService progressService;

  const HomeScreen({
    super.key,
    required this.projectService,
    required this.taskService,
    required this.progressService,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('DevPlan'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'Welcome to DevPlan!',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
