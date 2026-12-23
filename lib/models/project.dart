import 'package:uuid/uuid.dart';

const uuid = Uuid();

enum ProjectStatus {
  Planning,
  Active,
  Done,
}

class Project {
  final String projectID;
  final String projectName;
  final String projectDescription;
  final ProjectStatus projectStatus;
  final DateTime projectDateline;

  Project({
    String ? projectID,
    required this.projectName,
    required this.projectDescription,
    required this.projectStatus,
    required this.projectDateline}) : projectID = projectID ?? uuid.v4();
}
