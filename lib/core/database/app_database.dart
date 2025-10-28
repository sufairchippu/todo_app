import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class AppDatabase {
  static final AppDatabase instance = AppDatabase._init();
  static Database? _database;

  AppDatabase._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('todos.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future<void> _createDB(Database db, int version) async {
    await db.execute('''
    CREATE TABLE todos(
      id TEXT PRIMARY KEY,
      title TEXT NOT NULL,
      description TEXT,
      icon_index INTEGER,
      shrp_time TEXT,
      start_date TEXT,
      end_date TEXT,
      is_completed INTEGER NOT NULL,
      created_at TEXT NOT NULL
    )
    ''');
  }

  Future<void> close() async {
    final db = await database;
    db.close();
  }
}