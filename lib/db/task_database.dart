import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:list_todo/data_models/models/model.dart';
import 'package:list_todo/utils/db_keys.dart';
import 'package:list_todo/utils/task_keys.dart';

// Database source class for managing SQLite operations
class TaskDataBasesource {
  static final TaskDataBasesource _instace = TaskDataBasesource._();
  factory TaskDataBasesource() => _instace;

  TaskDataBasesource._() {
    _initDB();
  }

  static Database? _database;

  Future<Database> get database async {
    _database ??= await _initDB();
    return _database!;
  }

  Future<Database> _initDB() async {
    final dbpath = await getDatabasesPath();
    final path = join(dbpath, DBKeys.dbName);
    return openDatabase(
      path,
      version: 3, // Increment version for reminder fields
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
          CREATE TABLE ${DBKeys.dbTable}(
        ${TaskKeys.id} INTEGER PRIMARY KEY AUTOINCREMENT,
        ${TaskKeys.title} TEXT,
        ${TaskKeys.note} TEXT,
        ${TaskKeys.date} TEXT,
        ${TaskKeys.time} TEXT,
        ${TaskKeys.category} TEXT,
        ${TaskKeys.isComplete} INTEGER,
        ${TaskKeys.isDeleted} INTEGER DEFAULT 0,
        ${TaskKeys.reminderType} TEXT DEFAULT 'none',
        ${TaskKeys.hasReminder} INTEGER DEFAULT 0
        )
''');
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      // Add isDeleted column to existing tables
      await db.execute(
        'ALTER TABLE ${DBKeys.dbTable} ADD COLUMN ${TaskKeys.isDeleted} INTEGER DEFAULT 0',
      );
    }

    if (oldVersion < 3) {
      // Add reminder fields to existing tables
      await db.execute(
        'ALTER TABLE ${DBKeys.dbTable} ADD COLUMN ${TaskKeys.reminderType} TEXT DEFAULT \'none\'',
      );
      await db.execute(
        'ALTER TABLE ${DBKeys.dbTable} ADD COLUMN ${TaskKeys.hasReminder} INTEGER DEFAULT 0',
      );
    }
  }

  Future<int> addTask(TaskModels task) async {
    final db = await database;
    return db.transaction((txn) async {
      return await txn.insert(
        DBKeys.dbTable,
        task.toJson(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    });
  }

  Future<int> updateTask(TaskModels task) async {
    final db = await database;
    return db.transaction((txn) async {
      return await txn.update(
        DBKeys.dbTable,
        task.toJson(),
        where: 'id = ?',
        whereArgs: [task.id],
      );
    });
  }

  Future<int> deleteTask(TaskModels task) async {
    final db = await database;
    return db.transaction((txn) async {
      return await txn.delete(
        DBKeys.dbTable,
        where: 'id = ?',
        whereArgs: [task.id],
      );
    });
  }

  Future<List<TaskModels>> getAllTasks() async {
    final db = await database;
    final List<Map<String, dynamic>> data = await db.query(
      DBKeys.dbTable,
      where: '${TaskKeys.isDeleted} = ?',
      whereArgs: [0], // Only get non-deleted tasks
      orderBy: "id DESC",
    );

    return List.generate(data.length, (index) {
      return TaskModels.fromJson(data[index]);
    });
  }

  // Get deleted tasks for trash
  Future<List<TaskModels>> getDeletedTasks() async {
    final db = await database;
    final List<Map<String, dynamic>> data = await db.query(
      DBKeys.dbTable,
      where: '${TaskKeys.isDeleted} = ?',
      whereArgs: [1], // Only get deleted tasks
      orderBy: "id DESC",
    );

    return List.generate(data.length, (index) {
      return TaskModels.fromJson(data[index]);
    });
  }

  // Move task to trash (soft delete)
  Future<int> moveToTrash(TaskModels task) async {
    final db = await database;
    return db.transaction((txn) async {
      return await txn.update(
        DBKeys.dbTable,
        {TaskKeys.isDeleted: 1},
        where: 'id = ?',
        whereArgs: [task.id],
      );
    });
  }

  // Restore task from trash
  Future<int> restoreFromTrash(TaskModels task) async {
    final db = await database;
    return db.transaction((txn) async {
      return await txn.update(
        DBKeys.dbTable,
        {TaskKeys.isDeleted: 0},
        where: 'id = ?',
        whereArgs: [task.id],
      );
    });
  }

  // Permanently delete task from trash
  Future<int> permanentlyDeleteTask(TaskModels task) async {
    final db = await database;
    return db.transaction((txn) async {
      return await txn.delete(
        DBKeys.dbTable,
        where: 'id = ?',
        whereArgs: [task.id],
      );
    });
  }

  // Empty trash (permanently delete all deleted tasks)
  Future<int> emptyTrash() async {
    final db = await database;
    return db.transaction((txn) async {
      return await txn.delete(
        DBKeys.dbTable,
        where: '${TaskKeys.isDeleted} = ?',
        whereArgs: [1],
      );
    });
  }
}
