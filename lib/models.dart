// lib/models/task_model.dart
class StudyTask {
  final String id;
  final String subject;
  final String title;
  final DateTime dueTime;
  bool isCompleted;
  final DateTime createdAt;
  final String? priority;  // High, Medium, Low

  StudyTask({
    required this.id,
    required this.subject,
    required this.title,
    required this.dueTime,
    this.isCompleted = false,
    required this.createdAt,
    this.priority = 'Medium',
  });
  bool get isOverdue {
    return !isCompleted &&
        DateTime.now().isAfter(dueTime);
  }

  // Copy with method
  StudyTask copyWith({
    String? id,
    String? subject,
    String? title,
    DateTime? dueTime,
    bool? isCompleted,
    DateTime? createdAt,
    String? priority,
  }) {
    return StudyTask(
      id: id ?? this.id,
      subject: subject ?? this.subject,
      title: title ?? this.title,
      dueTime: dueTime ?? this.dueTime,
      isCompleted: isCompleted ?? this.isCompleted,
      createdAt: createdAt ?? this.createdAt,
      priority: priority ?? this.priority,
    );
  }

  // JSON methods
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'subject': subject,
      'title': title,
      'dueTime': dueTime.toIso8601String(),
      'isCompleted': isCompleted,
      'createdAt': createdAt.toIso8601String(),
      'priority': priority,
    };
  }

  factory StudyTask.fromJson(Map<String, dynamic> json) {
    return StudyTask(
      id: json['id'],
      subject: json['subject'],
      title: json['title'],
      dueTime: DateTime.parse(json['dueTime']),
      isCompleted: json['isCompleted'] ?? false,
      createdAt: DateTime.parse(json['createdAt']),
      priority: json['priority'] ?? 'Medium',
    );
  }
}