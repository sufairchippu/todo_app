import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:todo_scholar/features/todo/data/model/todo_model_impl.dart';

abstract class TodoRemoteDataSource {
  Future<List<TodoModel>> getTodos();
  Future<void> addTodo(TodoModel todo);
  Future<void> updateTodo(TodoModel todo);
  Future<void> deleteTodo(String id);
}

class TodoRemoteDataSourceImpl implements TodoRemoteDataSource {
  final SupabaseClient client;
  TodoRemoteDataSourceImpl(this.client);

  @override
  Future<List<TodoModel>> getTodos() async {
    final response = await client
        .from('todos')
        .select()
        .order('created_at', ascending: false);
    return (response as List).map((e) => TodoModel.fromSuperBase(e)).toList();
  }

  @override
  Future<void> addTodo(TodoModel todo) async {
    final response = await client
        .from('todos')
        .insert(todo.toSuperBase())
        .select();

    if (response.isEmpty) {
      throw Exception('Failed to insert todo');
    }
  }

  @override
  Future<void> updateTodo(TodoModel todo) async {
    await client.from('todos').update(todo.toSuperBase()).eq('id', todo.id);
  }

  @override
  Future<void> deleteTodo(String id) async {
    await client.from('todos').delete().eq('id', id);
  }
}
