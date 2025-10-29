import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_scholar/features/todo/presentation/providers/date_picker/date_picker_event.dart';
import 'package:todo_scholar/features/todo/presentation/providers/date_picker/date_picker_state.dart';


class AddTaskBloc extends Bloc<AddTaskEvent, AddTaskState> {
  AddTaskBloc() : super(const AddTaskState()) {
    on<StartDateSelected>((event, emit) {
      emit(state.copyWith(startDate: event.startDate));
    });

    on<EndDateSelected>((event, emit) {
      emit(state.copyWith(endDate: event.endDate));
    });
  }
}