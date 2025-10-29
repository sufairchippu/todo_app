import 'package:todo_scholar/features/todo/domain/entities/todo_entity_model.dart';
import 'package:todo_scholar/features/todo/domain/repo/todo_repo.dart';

class GetSingleTodo {
  final TodoRepository repository;

  GetSingleTodo(this.repository);
  Future<TodoEntity?> call(String id) async {
    return await repository.getSingleTodo(id);
  }
}
