import 'package:flutter/material.dart';
import 'package:task_management/models/project.dart';
import 'package:task_management/services/project_service.dart';

class ProjectForm extends StatefulWidget {
  final ProjectService projectService;
  final Project? project;

  const ProjectForm({
    super.key, 
    required this.projectService,
    this.project});

  @override
  State<ProjectForm> createState() => _ProjectFormState();
}

class _ProjectFormState extends State<ProjectForm> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final descriptionController = TextEditingController();
  final deadlineController = TextEditingController();
  String nameInput = '';
  String desInput = '';
  String statusSelected = '';

  ProjectStatus defaultSelectedStatus = ProjectStatus.Planning;
  DateTime? selectedDeadline;

  // Update project
  void initState() {
    super.initState();

    if (widget.project != null) {
      nameController.text = widget.project!.projectName;
      descriptionController.text = widget.project!.projectDescription;

      statusSelected = widget.project!.projectStatus.name;
      selectedDeadline = widget.project!.projectDateline;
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
        deadlineController.text =
            '${newDateLine.day}/${newDateLine.month}/${newDateLine.year}';
      });
    }
  }

  void onCreateProject() {
    setState(() {
      nameInput = nameController.text.trim();
      desInput = descriptionController.text.trim();
    });

    if (!_formKey.currentState!.validate()) return;

    final project = Project(
      projectID: widget.project?.projectID,
      projectName: nameController.text.trim(),
      projectDescription: descriptionController.text.trim(),
      projectStatus: defaultSelectedStatus,
      projectDateline: selectedDeadline!,
    );

    if (widget.project == null) {
      widget.projectService.createProject(project);
    } else {
      widget.projectService.updateProject(project);
    }

    Navigator.pop(context, true);
  }

  void onNameChanged(String newName) {
    setState(() {
      nameInput = newName;
    });
  }

  void onDesChanged(String newDes) {
    setState(() {
      desInput = newDes;
    });
  }

  void onStatusChanged(ProjectStatus? newStatus) {
    if (newStatus == null) return;

    setState(() {
      defaultSelectedStatus = newStatus;
      statusSelected = newStatus.name;
    });
  }

  @override
  void dispose() {
    nameController.dispose();
    descriptionController.dispose();
    deadlineController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Create Project'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Project Name', style: TextStyle(fontSize: 16)),
              const SizedBox(height: 8),

              TextFormField(
                controller: nameController,
                decoration: const InputDecoration(border: OutlineInputBorder()),
                onChanged: onNameChanged,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter name!';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              const Text('Project Description', style: TextStyle(fontSize: 16)),
              const SizedBox(height: 8),

              TextFormField(
                controller: descriptionController,
                maxLines: 4,
                decoration: const InputDecoration(border: OutlineInputBorder()),
                onChanged: onDesChanged,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter description!';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              const Text('Project Status', style: TextStyle(fontSize: 16)),
              const SizedBox(height: 8),

              DropdownButtonFormField<ProjectStatus>(
                initialValue: defaultSelectedStatus,
                decoration: const InputDecoration(border: OutlineInputBorder()),
                items: ProjectStatus.values.map((status) {
                  return DropdownMenuItem(
                    value: status,
                    child: Text(status.name),
                  );
                }).toList(),
                onChanged: onStatusChanged,
              ),

              const SizedBox(height: 20),

              const Text('Project Deadline', style: TextStyle(fontSize: 16)),
              const SizedBox(height: 8),

              TextFormField(
                controller: deadlineController,
                readOnly: true,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  suffixIcon: Icon(Icons.calendar_month),
                ),
                onTap: onDateLineChanged,
                validator: (value) {
                  if (deadlineController.text.trim().isEmpty ||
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
                  onPressed: onCreateProject,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue.shade800,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Create', style: TextStyle(fontSize: 17)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
