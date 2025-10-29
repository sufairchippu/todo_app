part of 'single_todo_bloc.dart';


abstract class SingleTodoEvent extends Equatable {
  const SingleTodoEvent();

  @override
  List<Object> get props => [];
}

class LoadSingleTodo extends SingleTodoEvent {
  final String id;
  const LoadSingleTodo(this.id);

  @override
  List<Object> get props => [id];
}