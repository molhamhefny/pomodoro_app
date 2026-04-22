import 'package:pomodoro/generated/locale_keys.g.dart';


enum TaskStatus {
  pending,
  inProgress,
  done;

  String get displayKey {
    switch (this) {
      case TaskStatus.pending:
        return LocaleKeys.status_pending;
      case TaskStatus.inProgress:
        return LocaleKeys.status_in_progress;
      case TaskStatus.done:
        return LocaleKeys.status_done;
    }
  }

  String get storageName {
    switch (this) {
      case TaskStatus.pending:
        return 'pending';
      case TaskStatus.inProgress:
        return 'in_progress';
      case TaskStatus.done:
        return 'done';
    }
  }

  static TaskStatus fromString(String value) {
    return TaskStatus.values.firstWhere(
      (e) => e.storageName == value,
      orElse: () => TaskStatus.pending,
    );
  }
}

class Task {
  final String id;
  final String title;
  final String description;
  final int expectedDuration;
  final DateTime expectedDate;
  final TaskStatus status;

  Task({
    required this.id,
    required this.title,
    this.description = '',
    this.expectedDuration = 0,
    required this.expectedDate,
    this.status = TaskStatus.pending,
  });

  Task copyWith({
    String? title,
    String? description,
    int? expectedDuration,
    DateTime? expectedDate,
    TaskStatus? status,
  }) {
    return Task(
      id: id,
      title: title ?? this.title,
      description: description ?? this.description,
      expectedDuration: expectedDuration ?? this.expectedDuration,
      expectedDate: expectedDate ?? this.expectedDate,
      status: status ?? this.status,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'description': description,
    'expectedDuration': expectedDuration,
    'expectedDate': expectedDate.toIso8601String(),
    'status': status.storageName,
  };

  static Task fromJson(Map<String, dynamic> json) => Task(
    id: json['id'] as String,
    title: json['title'] as String,
    description: json['description'] as String? ?? '',
    expectedDuration: json['expectedDuration'] as int? ?? 0,
    expectedDate: DateTime.parse(json['expectedDate'] as String),
    status: TaskStatus.fromString(json['status'] as String? ?? 'pending'),
  );
}
