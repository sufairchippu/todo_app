import 'package:todo_scholar/features/todo/domain/entities/todo_entity_model.dart';
import 'package:todo_scholar/features/todo/domain/repo/todo_repo.dart';


class GetTodos {
  final TodoRepository repository;
  GetTodos(this.repository);

  Future<List<TodoEntity>> call() async {
    return await repository.getTodos();
  }
}