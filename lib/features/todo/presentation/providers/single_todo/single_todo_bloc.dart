import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:todo_scholar/features/todo/domain/entities/todo_entity_model.dart';
import 'package:todo_scholar/features/todo/domain/repo/todo_repo.dart';


part 'single_todo_state.dart';
part 'single_todo_event.dart';
class SingleTodoBloc extends Bloc<SingleTodoEvent, SingleTodoState> {
  final TodoRepository repository;

  SingleTodoBloc(this.repository) : super(SingleTodoLoading()) {
    on<LoadSingleTodo>(_onLoadSingleTodo);
  }

  Future<void> _onLoadSingleTodo(
    LoadSingleTodo event,
    Emitter<SingleTodoState> emit,
  ) async {
    emit(SingleTodoLoading());
    try {
      final todo = await repository.getSingleTodo(event.id);
      if (todo != null) {
        emit(SingleTodoLoaded(todo));
      } else {
        emit(const SingleTodoError("Todo not found"));
      }
    } catch (e) {
      emit(SingleTodoError("Failed to load todo: $e"));
    }
  }
}