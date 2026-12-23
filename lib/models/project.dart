import 'package:uuid/uuid.dart';

const uuid = Uuid();

enum ProjectStatus {
  planning,
  active,
  completed,
}

class Project {
  final String projectID;
  final String projectName;
  final String projectDescription;
  final ProjectStatus projectStatus;
  final DateTime projectDateline;

  Project({
    required this.projectName,
    required this.projectDescription,
    required this.projectStatus,
    required this.projectDateline}) : projectID = uuid.v4();
}
