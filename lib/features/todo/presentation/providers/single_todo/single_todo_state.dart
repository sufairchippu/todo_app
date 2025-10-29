part of 'single_todo_bloc.dart';

sealed class SingleTodoState extends Equatable {
  const SingleTodoState();

  @override
  List<Object> get props => [];
}

class SingleTodoLoading extends SingleTodoState {}

class SingleTodoLoaded extends SingleTodoState {
  final TodoEntity todo;
  const SingleTodoLoaded(this.todo);

  @override
  List<Object> get props => [todo];
}

class SingleTodoError extends SingleTodoState {
  final String message;
  const SingleTodoError(this.message);

  @override
  List<Object> get props => [message];
}