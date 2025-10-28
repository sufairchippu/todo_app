import 'package:flutter/material.dart';

class TodoEntity {
  final String id;
  final String title;
  final String? description;
  final TimeOfDay? shrpTime;
  final DateTime? startDate;
  final DateTime? endDate;
  final bool isCompleted;
  final DateTime createdAt;

  const TodoEntity({
    required this.id,
    required this.title,
    this.description,
    this.shrpTime,
    this.startDate,
    this.endDate,
    required this.isCompleted,
    required this.createdAt,
  });
}