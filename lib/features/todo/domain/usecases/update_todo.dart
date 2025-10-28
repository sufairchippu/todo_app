import 'package:todo_scholar/features/todo/domain/entities/todo_entity_model.dart';
import 'package:todo_scholar/features/todo/domain/repo/todo_repo.dart';

class UpdateTodo {
  final TodoRepository repository;
  UpdateTodo(this.repository);

  Future<void> call(TodoEntity todo) async {
    await repository.updateTodo(todo);
  }
}