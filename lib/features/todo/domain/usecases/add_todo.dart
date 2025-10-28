import 'package:todo_scholar/features/todo/domain/entities/todo_entity_model.dart';
import 'package:todo_scholar/features/todo/domain/repo/todo_repo.dart';

class AddTodo {
  final TodoRepository repository;
  AddTodo(this.repository);

  Future<void> call(TodoEntity todo) async {
    await repository.addTodo(todo);
  }
}