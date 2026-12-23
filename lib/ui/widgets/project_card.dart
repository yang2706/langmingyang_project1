
import 'package:flutter/material.dart';
import 'package:task_management/models/project.dart';
import 'package:task_management/models/task.dart';

class ProjectCard extends StatelessWidget {
  final Project project;
  final List<Task> tasks;
  final VoidCallback onTap;
  final VoidCallback onDelete;
  final VoidCallback? onEdit;

  const ProjectCard({
    super.key,
    required this.project,
    required this.tasks,
    required this.onTap,
    required this.onDelete,
    this.onEdit
  });

  @override
  Widget build(BuildContext context) {
    final completedTasks = tasks
        .where((task) => task.taskStatus == TaskStatus.Completed)
        .length;

    final progress = tasks.isEmpty
        ? 0.0
        : completedTasks / tasks.length;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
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
                    project.projectName,
                    style: const TextStyle(fontSize: 15, color: Colors.white),
                  ),
                ),
                Text(
                  'Dateline: ${project.projectDateline.day}/${project.projectDateline.month}/${project.projectDateline.year}',
                  style: const TextStyle(fontSize: 12, color: Colors.white),
                ),
                

                PopupMenuButton<String>(
                  tooltip: 'Project actions',
                  icon: const Icon(Icons.more_vert, color: Colors.white),
                  onSelected: (value) {
                    if (value == 'edit') {
                      onEdit?.call();
                    } else if (value == 'delete') {
                      onDelete();
                    }
                  },
                  itemBuilder: (context) => const [
                    PopupMenuItem<String>(
                      value: 'edit',
                      child: Row(
                        children: [
                          Icon(Icons.edit, size: 20),
                          SizedBox(width: 8),
                          Text('Edit'), 
                        ],
                      ),
                    ),
                    PopupMenuItem<String>(
                      value: 'delete',
                      child: Row(
                        children: [
                          Icon(Icons.delete_outline, size: 20),
                          SizedBox(width: 8),
                          Text('Delete'),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 10),
            Text('Status: ${project.projectStatus.name}',
            style: TextStyle(fontSize: 12, color: Colors.white),),
            const SizedBox(height: 10),
            Text(
              'All tasks: ${tasks.length}',
              style: const TextStyle(fontSize: 12, color: Colors.white),
            ),

            const SizedBox(height: 8),

            const Text(
              'Progress:',
              style: TextStyle(fontSize: 12, color: Colors.white),
            ),

            const SizedBox(height: 5),

            ClipRRect(
              borderRadius: BorderRadius.circular(5),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 20,
                backgroundColor: Colors.white,
                valueColor:  AlwaysStoppedAnimation(
                  Colors.green.shade600,
                ),
              ),
            ),

            Center(
              child: Text(
                '${(progress * 100).toInt()}%',
                style: const TextStyle(fontSize: 12, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
