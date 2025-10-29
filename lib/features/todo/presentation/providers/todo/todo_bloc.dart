import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:todo_scholar/features/todo/domain/entities/todo_entity_model.dart';
import 'package:todo_scholar/features/todo/domain/repo/todo_repo.dart';

part 'todo_event.dart';
part 'todo_state.dart';

class TodoBloc extends Bloc<TodoEvent, TodoState> {
  final TodoRepository repository;

  TodoBloc(this.repository) : super(TodoLoading()) {
    on<LoadTodos>(_onLoadTodos);
    on<AddTodoEvent>(_onAddTodo);
    on<UpdateTodoEvent>(_onUpdateTodo);
    on<DeleteTodoEvent>(_onDeleteTodo);
    // on<GetSingleTodEvent>(_onGetSingleTodo);
  }
  // _onGetSingleTodo(GetSingleTodEvent event, Emitter<TodoState> emit) async {
  //   emit(TodoLoading());
  //   try {
  //     final todo = await repository.getSingleTodo(event.id);
  //     emit(SingleLoaded(todo!));
  //   } catch (e) {
  //     emit(TodoError('Failed to load todos: $e'));
  //   }
  // }

  Future<void> _onLoadTodos(LoadTodos event, Emitter<TodoState> emit) async {
     if (state is! TodoLoaded) emit(TodoLoading());

    try {
      final todos = await repository.getTodos();
      emit(TodoLoaded(todos));
    } catch (e) {
      emit(TodoError('Failed to load todos: $e'));
    }
  }

  Future<void> _onAddTodo(AddTodoEvent event, Emitter<TodoState> emit) async {
    await repository.addTodo(event.todo);
    add(LoadTodos());
  }

  Future<void> _onUpdateTodo(
    UpdateTodoEvent event,
    Emitter<TodoState> emit,
  ) async {
    await repository.updateTodo(event.todo);
    add(LoadTodos());
  }

  Future<void> _onDeleteTodo(
    DeleteTodoEvent event,
    Emitter<TodoState> emit,
  ) async {
    await repository.deleteTodo(event.id);
    add(LoadTodos());
  }
}
