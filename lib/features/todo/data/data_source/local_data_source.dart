import 'package:sqflite/sqflite.dart';
import 'package:todo_scholar/core/database/app_database.dart';
import 'package:todo_scholar/features/todo/data/model/todo_model_impl.dart';

abstract class TodoLocalDataSource {
  Future<List<TodoModel>> getTodos();
  Future<void> insertTodo(TodoModel todo);
  Future<void> updateTodo(TodoModel todo);
  Future<void> deleteTodo(String id);
  Future<TodoModel?> getSingleTodo(String id);

  Future<void> clearAll();
}

class TodoLocalDataSourceImpl implements TodoLocalDataSource {
  final AppDatabase dbInstance = AppDatabase.instance;

  @override
  Future<List<TodoModel>> getTodos() async {
    final db = await dbInstance.database;
    final result = await db.query('todos', orderBy: 'created_at DESC');
    return result.map((e) => TodoModel.fromMap(e)).toList();
  }

  @override
  Future<void> insertTodo(TodoModel todo) async {
    final db = await dbInstance.database;
    await db.insert(
      'todos',
      todo.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  @override
  Future<void> updateTodo(TodoModel todo) async {
    final db = await dbInstance.database;
    await db.update(
      'todos',
      todo.toMap(),
      where: 'id = ?',
      whereArgs: [todo.id],
    );
  }

  @override
  Future<void> deleteTodo(String id) async {
    final db = await dbInstance.database;
    await db.delete('todos', where: 'id = ?', whereArgs: [id]);
  }

  @override
  Future<void> clearAll() async {
    final db = await dbInstance.database;
    await db.delete('todos');
  }

  @override
  Future<TodoModel?> getSingleTodo(String id) async {
    final db = await dbInstance.database;
    final listTodo = await db.query('todos', where: 'id = ?', whereArgs: [id]) ; 
    if (listTodo.isNotEmpty) {
      return TodoModel.fromMap(listTodo.first);
    } else {
      return null;
    }
  }
}
