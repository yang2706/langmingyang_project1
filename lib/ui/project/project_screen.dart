
import 'package:flutter/material.dart';
import 'package:task_management/models/project.dart';
import 'package:task_management/services/project_service.dart';
import 'package:task_management/services/task_service.dart';
import 'package:task_management/ui/project/project_form.dart';
import 'package:task_management/ui/task/task_screen.dart';
import 'package:task_management/ui/widgets/project_card.dart';

class ProjectScreen extends StatefulWidget {
  final ProjectService projectService;
  final TaskService taskService;

  const ProjectScreen({
    super.key,
    required this.projectService,
    required this.taskService,
  });

  @override
  State<ProjectScreen> createState() => _ProjectScreenState();
}

class _ProjectScreenState extends State<ProjectScreen> {
  String searchQuery = '';

  List<Project> get filteredProjects {
    return widget.projectService.projects.where((project) {
      return project.projectName
          .toLowerCase()
          .contains(searchQuery.toLowerCase());
    }).toList();
  }

  Future<void> openProjectForm() async {
    final result = await Navigator.push(
      context,
      
      MaterialPageRoute(
        builder: (context) => ProjectForm(
          projectService: widget.projectService,
        ),
      ),
    );

    if (!mounted) return;

    if (result == true) {
      setState(() {});
    }
  }

  void openProject(Project project) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => TaskScreen(
          project: project,
          taskService: widget.taskService,
        ),
      ),
    );

    if (!mounted) return;

    setState(() {});
  }

  void deleteProject(Project project) { 
     widget.projectService.deleteProject(project);

    if (!mounted) return;

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final projects = filteredProjects;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20,),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start, 
            children: [
              const SizedBox(height: 15),

              const Text(
                'DevPlan',
                style: TextStyle(fontSize: 27),
              ),

              const SizedBox(height: 10),

              // Search project
              TextField(
                textAlign: TextAlign.center,
                onChanged: (value) {
                  setState(() {
                    searchQuery = value;
                  });
                },
                decoration: InputDecoration(
                  hintText: 'Search project',
                  
                  
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 3,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),

              const SizedBox(height: 10),

              // Welcome banner
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.blue.shade800,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text(
                  'DevPlan is a task management app that helps users organize projects, create tasks, set deadlines, track progress, and manage their work efficiently',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
              ),

              const SizedBox(height: 15),

              // Project count
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 0,
                  vertical: 0,
                ),
                decoration: BoxDecoration(
                  
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  'My project: ${widget.projectService.projects.length}',
                  style: TextStyle(fontSize: 18),
                  
                ),
                
              ),

              const SizedBox(height: 10),

              // Project list
              Expanded(
                child: projects.isEmpty
                    ? const Center(
                        child: Text('No projects found'),
                      )
                    : ListView.builder(
                        itemCount: projects.length,
                        itemBuilder: (context, index) {
                          final project = projects[index];

                          final tasks = widget.taskService
                              .getTaskByProjectId(project.projectID);

                          return ProjectCard(
                            project: project,
                            tasks: tasks,
                            onTap: () => openProject(project),
                            onDelete: () => deleteProject(project),
                              
                            
                          );
                        },
                      ),
              ),

              // Create project
              SizedBox(
                width: double.infinity,
                height: 42,
                child: ElevatedButton(
                  onPressed: openProjectForm,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue.shade800,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    '+ Create new',
                    style: TextStyle(fontSize: 21),
                  ),
                ),
              ),

              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
      
    );
  }
}
