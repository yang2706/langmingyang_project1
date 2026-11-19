enum ProjectStatus {
  planning,
  active,
  completed,
  onHold,
}

class Project {
  final String id;
  final String title;
  final String description;
  final String categoryId;
  final DateTime createdAt;
  final DateTime? deadline;
  final ProjectStatus status;

  const Project({
    required this.id,
    required this.title,
    required this.description,
    required this.categoryId,
    required this.createdAt,
    this.deadline,
    this.status = ProjectStatus.planning,
  });

  Project copyWith({
    String? title,
    String? description,
    String? categoryId,
    DateTime? deadline,
    ProjectStatus? status,
  }) {
    return Project(
      id: id,
      title: title ?? this.title,
      description: description ?? this.description,
      categoryId: categoryId ?? this.categoryId,
      createdAt: createdAt,
      deadline: deadline ?? this.deadline,
      status: status ?? this.status,
    );
  }
}