
import 'package:flutter/material.dart';
import 'package:task_management/models/task.dart';
import 'package:task_management/services/task_service.dart';

class TaskForm extends StatefulWidget {
  final String projectID;
  final TaskService taskService;
  final Task? task;

  const TaskForm({
    super.key,
    required this.projectID,
    required this.taskService,
    this.task,
  });

  @override
  State<TaskForm> createState() => _TaskFormState();
}

class _TaskFormState extends State<TaskForm> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final deadLineController = TextEditingController();
  String nameInput = '';
  String statusSelected = '';
  TaskStatus defaultSelectedStatus= TaskStatus.Todo;
  DateTime? selectedDeadline;

  // Edit task
  void initState() {
    super.initState();

    if (widget.task != null) {
      nameController.text = widget.task!.taskName;
      statusSelected = widget.task!.taskStatus.name;
      selectedDeadline = widget.task!.taskDateline;
    }
  }
  void onDateLineChanged() async {
    final newDateLine = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );

    if (newDateLine != null) {
      setState(() {
        selectedDeadline = newDateLine;
        deadLineController.text =
            '${newDateLine.day}/${newDateLine.month}/${newDateLine.year}';
      });
    }
  }

  void onNameChanged(String newName){
    setState(() {
      nameInput = newName;
    });
  }

  void onStatusChanged(TaskStatus? newStatus){
    if (newStatus == null) return;
    setState(() {
      defaultSelectedStatus = newStatus;
      statusSelected = newStatus.name;
      
    });
  }

  void onAddTask() {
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
      taskID: widget.task?.taskID,
      projectID: widget.projectID,
      taskName: nameController.text.trim(),
      taskStatus: defaultSelectedStatus,
      taskDateline: selectedDeadline!,
    );

    
    if(widget.task == null){
      widget.taskService.addTask(task);
    } else {
      widget.taskService.updateTask(task);
    }

    Navigator.pop(context, true);
  }

  @override
  void dispose() {
    nameController.dispose();
    deadLineController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Add task'),
        backgroundColor: Colors.white,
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
                onChanged: onNameChanged,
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
                value: defaultSelectedStatus,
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
                      defaultSelectedStatus = value;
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

              TextFormField(
                controller: deadLineController,
                readOnly: true,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  suffixIcon: Icon(Icons.calendar_month),
                ),
                onTap: onDateLineChanged,
                validator: (value) {
                  if (deadLineController.text.trim().isEmpty ||
                      selectedDeadline == null) {
                    return 'Please set deadline!';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 35),

              SizedBox(
                width: double.infinity,
                height: 45,
                child: ElevatedButton(
                  onPressed: onAddTask,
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

