import 'package:equatable/equatable.dart';

class AddTaskState extends Equatable {
  final DateTime? startDate;
  final DateTime? endDate;

  const AddTaskState({
    this.startDate,
    this.endDate,
  });

  AddTaskState copyWith({
    DateTime? startDate,
    DateTime? endDate,
  }) {
    return AddTaskState(
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
    );
  }

  @override
  List<Object?> get props => [startDate, endDate];
}