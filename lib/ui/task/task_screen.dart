import 'package:flutter/material.dart';
import 'package:task_management/models/project.dart';
import 'package:task_management/models/task.dart';
import 'package:task_management/services/task_service.dart';
import 'package:task_management/ui/task/task_form.dart';
import 'package:task_management/ui/widgets/task_card.dart';

class TaskScreen extends StatefulWidget {
  final Project project;
  final TaskService taskService;

  const TaskScreen({
    super.key,
    required this.project,
    required this.taskService,
  });

  @override
  State<TaskScreen> createState() => _TaskScreenState();
}

class _TaskScreenState extends State<TaskScreen> {
  List<Task> get projectTasks {
    return widget.taskService.getTaskByProjectId(widget.project.projectID);
  }

  double get progress {
    if (projectTasks.isEmpty) return 0;

    final completed = projectTasks
        .where((task) => task.taskStatus == TaskStatus.Completed)
        .length;

    return completed / projectTasks.length;
  }

  void openTaskForm() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => TaskForm(
          projectID: widget.project.projectID,
          taskService: widget.taskService,
        ),
      ),
    );

    if (result == true) {
      setState(() {});
    }
  }

  void deleteTask(String taskID) {
    widget.taskService.deleteTask(taskID);
    setState(() {});
  }

  void updateTask(Task task) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => TaskForm(
          projectID: widget.project.projectID,
          taskService: widget.taskService,
          task: task,
        ),
      ),
    );

    if (result == true) {
      setState(() {});
    }
  }

  void onBack() {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final tasks = projectTasks;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 12),

              IconButton(
                onPressed: onBack,
                icon: const Icon(Icons.arrow_back),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),

              const SizedBox(height: 15),

              // Project information
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.blue.shade800,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            widget.project.projectName,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                            ),
                          ),
                        ),
                        Text(
                          'Dateline: ${widget.project.projectDateline.day}/${widget.project.projectDateline.month}/${widget.project.projectDateline.year}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 5),

                    const Text(
                      'Description:',
                      style: TextStyle(color: Colors.white, fontSize: 13),
                    ),

                    Text(
                      widget.project.projectDescription,
                      style: const TextStyle(color: Colors.white, fontSize: 12),
                    ),

                    const SizedBox(height: 45),
                    Text(
                      'Status: ${widget.project.projectStatus.name}',
                      style: TextStyle(fontSize: 13, color: Colors.white),
                    ),

                    const SizedBox(height: 8),
                    Text(
                      'All tasks: ${tasks.length}',
                      style: const TextStyle(color: Colors.white, fontSize: 13),
                    ),

                    const SizedBox(height: 8),

                    const Text(
                      'Progress:',
                      style: TextStyle(color: Colors.white, fontSize: 13),
                    ),

                    const SizedBox(height: 5),

                    ClipRRect(
                      borderRadius: BorderRadius.circular(5),
                      child: LinearProgressIndicator(
                        value: progress,
                        minHeight: 20,
                        backgroundColor: Colors.white,
                        valueColor: const AlwaysStoppedAnimation(Colors.green),
                      ),
                    ),

                    Center(
                      child: Text(
                        '${(progress * 100).toInt()}%',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 15),

              // My tasks and Add task
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 0,
                      vertical: 0,
                    ),
                    decoration: BoxDecoration(),
                    child: Text('My tasks:', style: TextStyle(fontSize: 18)),
                  ),

                  ElevatedButton(
                    onPressed: openTaskForm,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue.shade800,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('Add task'),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              // Task list
              Expanded(
                child: tasks.isEmpty
                    ? const Center(
                        child: Text('Empty', style: TextStyle(fontSize: 24)),
                      )
                    : ListView.builder(
                        itemCount: tasks.length,
                        itemBuilder: (context, index) {
                          final task = tasks[index];

                          return TaskCard(
                            task: task,
                            onDelete: () => deleteTask(task.taskID),
                            onEdit: () => updateTask(task),
                            
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
