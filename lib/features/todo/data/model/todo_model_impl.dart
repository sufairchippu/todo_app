import 'package:todo_scholar/features/todo/domain/entities/todo_entity_model.dart';

class TodoModel extends TodoEntity {
  TodoModel({
    required super.id,
    required super.title,
    required super.isCompleted,
    required super.createdAt,
    super.description,

    super.shrpTime,
    super.startDate,
    super.endDate,
  });
  factory TodoModel.fromMap(Map<String, dynamic> map) {
    return TodoModel(
      id: map['id'] as String,
      title: map['title'],
      description: map['description'],

      shrpTime: map['shrp_time'],
      startDate: map['start_date'] != null
          ? DateTime.parse(map['start_date'])
          : null,
      endDate: map['end_date'] != null ? DateTime.parse(map['end_date']) : null,
      isCompleted: (map['is_completed'] as int) == 1,
      createdAt: DateTime.parse(map['created_at']),
    );
  }
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,

      'shrp_time': shrpTime,
      'start_date': startDate?.toIso8601String(),
      'end_date': endDate?.toIso8601String(),
      'is_completed': isCompleted ? 1 : 0,
      'created_at': createdAt.toIso8601String(),
    };
  }

  factory TodoModel.fromSuperBase(Map<String, dynamic> map) {
    return TodoModel(
      id: map['id'] as String,
      title: map['title'],
      description: map['description'],

      shrpTime: map['shrp_time'],
      startDate: map['start_date'] != null
          ? DateTime.parse(map['start_date'])
          : null,
      endDate: map['end_date'] != null ? DateTime.parse(map['end_date']) : null,
      isCompleted: map['is_completed'] ?? false,
      createdAt: DateTime.parse(map['created_at']),
    );
  }
  Map<String, dynamic> toSuperBase() {
    return {
      'title': title,
      'description': description,

      'shrp_time': shrpTime,
      'start_date': startDate?.toIso8601String(),
      'end_date': endDate?.toIso8601String(),
      'is_completed': isCompleted,
      'created_at': createdAt.toIso8601String(),
    };
  }
}
