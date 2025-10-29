import 'dart:developer';

import 'package:todo_scholar/features/todo/data/data_source/local_data_source.dart';
import 'package:todo_scholar/features/todo/data/data_source/todo_superbase_datasource.dart';
import 'package:todo_scholar/features/todo/data/model/todo_model_impl.dart';
import 'package:todo_scholar/features/todo/domain/entities/todo_entity_model.dart';
import 'package:todo_scholar/features/todo/domain/repo/todo_repo.dart';

class TodoRepositoryImpl implements TodoRepository {
  final TodoRemoteDataSource remote;
  final TodoLocalDataSource local;

  TodoRepositoryImpl(this.remote, this.local);

  @override
  Future<List<TodoEntity>> getTodos() async {
    try {
      final remoteTodos = await remote.getTodos();
      // ✅ sync local db
      for (final todo in remoteTodos) {
        await local.clearAll();

        await local.insertTodo(todo);
      }
      return remoteTodos;
    } catch (e) {
      log('---- $e');
      // 🔁 Fallback to offline data
      return await local.getTodos();
    }
  }

  @override
  Future<void> addTodo(TodoEntity todo) async {
    final model = TodoModel(
      id: todo.id,
      title: todo.title,
      description: todo.description,

      shrpTime: todo.shrpTime,
      startDate: todo.startDate,
      endDate: todo.endDate,
      isCompleted: todo.isCompleted,
      createdAt: todo.createdAt,
    );

    await local.insertTodo(model);
    try {
      await remote.addTodo(model);
    } catch (_) {
      // optionally queue unsynced tasks
    }
  }

  @override
  Future<void> updateTodo(TodoEntity todo) async {
    final model = TodoModel(
      id: todo.id,
      title: todo.title,
      description: todo.description,
      shrpTime: todo.shrpTime,
      startDate: todo.startDate,
      endDate: todo.endDate,
      isCompleted: todo.isCompleted,
      createdAt: todo.createdAt,
    );

    await local.updateTodo(model);
    try {
      await remote.updateTodo(model);
    } catch (_) {}
  }

  @override
  Future<void> deleteTodo(String id) async {
    await local.deleteTodo(id);
    try {
      await remote.deleteTodo(id);
    } catch (_) {}
  }

  @override
  Future<TodoEntity?> getSingleTodo(String id) async {
    final todo = await local.getSingleTodo(id);
    return todo;
  }
}
