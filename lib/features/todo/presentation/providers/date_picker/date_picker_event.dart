import 'package:equatable/equatable.dart';

abstract class AddTaskEvent extends Equatable {
  const AddTaskEvent();

  @override
  List<Object?> get props => [];
}

class StartDateSelected extends AddTaskEvent {
  final DateTime startDate;

  const StartDateSelected(this.startDate);

  @override
  List<Object?> get props => [startDate];
}

class EndDateSelected extends AddTaskEvent {
  final DateTime endDate;

  const EndDateSelected(this.endDate);

  @override
  List<Object?> get props => [endDate];
}