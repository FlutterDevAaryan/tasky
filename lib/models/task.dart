enum TaskStatus { todo, inProgress, done }

enum AssigneeType { contractor, teacher }

class TaskMedia {
  final String id;
  final String url;
  final String fileName;
  final String fileType; // 'image', 'video', 'pdf', 'doc', 'excel'
  final DateTime uploadedAt;

  TaskMedia({
    required this.id,
    required this.url,
    required this.fileName,
    required this.fileType,
    required this.uploadedAt,
  });
}

class Task {
  final String id;
  final String title;
  final String description;
  final DateTime deadline;
  final TaskStatus status;
  final String assignedBy;
  final AssigneeType assigneeType;
  final List<String> assignedEmployees;
  final DateTime createdAt;
  final String? classroom;
  final String? floor;
  final List<TaskMedia> mediaFiles;

  Task({
    required this.id,
    required this.title,
    required this.description,
    required this.deadline,
    this.status = TaskStatus.todo,
    required this.assignedBy,
    required this.assigneeType,
    this.assignedEmployees = const [],
    required this.createdAt,
    this.classroom,
    this.floor,
    this.mediaFiles = const [],
  });

  Task copyWith({
    String? id,
    String? title,
    String? description,
    DateTime? deadline,
    TaskStatus? status,
    String? assignedBy,
    AssigneeType? assigneeType,
    List<String>? assignedEmployees,
    DateTime? createdAt,
    String? classroom,
    String? floor,
    List<TaskMedia>? mediaFiles,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      deadline: deadline ?? this.deadline,
      status: status ?? this.status,
      assignedBy: assignedBy ?? this.assignedBy,
      assigneeType: assigneeType ?? this.assigneeType,
      assignedEmployees: assignedEmployees ?? this.assignedEmployees,
      createdAt: createdAt ?? this.createdAt,
      classroom: classroom ?? this.classroom,
      floor: floor ?? this.floor,
      mediaFiles: mediaFiles ?? this.mediaFiles,
    );
  }
} 