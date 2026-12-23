
import 'package:flutter/material.dart';
import 'package:task_management/models/task.dart';
import 'package:task_management/services/task_service.dart';

class TaskForm extends StatefulWidget {
  final String projectID;
  final TaskService taskService;

  const TaskForm({
    super.key,
    required this.projectID,
    required this.taskService,
  });

  @override
  State<TaskForm> createState() => _TaskFormState();
}

class _TaskFormState extends State<TaskForm> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();

  TaskStatus selectedStatus = TaskStatus.todo;
  DateTime? selectedDeadline;

  Future<void> pickDeadline() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      setState(() {
        selectedDeadline = picked;
      });
    }
  }

  void saveTask() {
    if (!_formKey.currentState!.validate()) return;

    if (selectedDeadline == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select task deadline'),
        ),
      );
      return;
    }

    final task = Task(
      projectID: widget.projectID,
      taskName: nameController.text.trim(),
      taskStatus: selectedStatus,
      taskDateline: selectedDeadline!,
    );

    widget.taskService.addTask(task);

    Navigator.pop(context, true);
  }

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Add Task'),
        backgroundColor: Colors.grey.shade300,
        foregroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Task Name',
                style: TextStyle(fontSize: 16),
              ),

              const SizedBox(height: 8),

              TextFormField(
                controller: nameController,
                decoration: const InputDecoration(
                  hintText: 'Enter task name',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter task name';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              const Text(
                'Task Status',
                style: TextStyle(fontSize: 16),
              ),

              const SizedBox(height: 8),

              DropdownButtonFormField<TaskStatus>(
                value: selectedStatus,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                ),
                items: TaskStatus.values.map((status) {
                  return DropdownMenuItem(
                    value: status,
                    child: Text(status.name),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      selectedStatus = value;
                    });
                  }
                },
              ),

              const SizedBox(height: 20),

              const Text(
                'Task Deadline',
                style: TextStyle(fontSize: 16),
              ),

              const SizedBox(height: 8),

              OutlinedButton.icon(
                onPressed: pickDeadline,
                icon: const Icon(Icons.calendar_month),
                label: Text(
                  selectedDeadline == null
                      ? 'Select deadline'
                      : '${selectedDeadline!.day}/${selectedDeadline!.month}/${selectedDeadline!.year}',
                ),
              ),

              const SizedBox(height: 35),

              SizedBox(
                width: double.infinity,
                height: 45,
                child: ElevatedButton(
                  onPressed: saveTask,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue.shade800,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text(
                    'Add',
                    style: TextStyle(fontSize: 17),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
