import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../models/task_model.dart';

class DatabaseService {
  DatabaseService._init();

  static final DatabaseService instance = DatabaseService._init();

  static Database? _database;

  // ===========================
  // Default Lists
  // ===========================

  static const List<String> defaultLists = [
    'Default',
    'Personal',
    'Shopping',
    'Wishlist',
    'Work',
  ];

  // ===========================
  // Database Instance
  // ===========================

  Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await _initDB('tasks.db');

    return _database!;
  }

  // ===========================
  // Initialize Database
  // ===========================

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();

    final path = join(dbPath, filePath);

    // تم التحديث إلى الإصدار 4
    return await openDatabase(
      path,
      version: 4,
      onCreate: _createDB,
      onUpgrade: _onUpgrade,
    );
  }

  // ===========================
  // Create Database
  // ===========================

  Future<void> _createDB(Database db, int version) async {
    // ===========================
    // Tasks Table
    // ===========================
    // تمت إضافة أعمدة userId و isSynced
    await db.execute('''
      CREATE TABLE tasks(
        id TEXT PRIMARY KEY,
        title TEXT NOT NULL,
        description TEXT,
        taskList TEXT NOT NULL,
        priority TEXT NOT NULL,
        isCompleted INTEGER NOT NULL,
        userId TEXT NOT NULL,
        isSynced INTEGER NOT NULL DEFAULT 0
      )
    ''');

    // ===========================
    // Lists Table
    // ===========================
    // تمت إضافة أعمدة userId و isSynced
    await db.execute('''
      CREATE TABLE lists(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT UNIQUE NOT NULL,
        userId TEXT NOT NULL,
        isSynced INTEGER NOT NULL DEFAULT 0
      )
    ''');

    // ===========================
    // Insert Default Lists
    // ===========================

    final batch = db.batch();

    for (final list in defaultLists) {
      batch.insert('lists', {'name': list, 'userId': '', 'isSynced': 0});
    }

    await batch.commit(noResult: true);
  }

  // ===========================
  // Upgrade Database
  // ===========================

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      await db.execute('''
        ALTER TABLE tasks
        ADD COLUMN taskList TEXT NOT NULL DEFAULT "Default"
        ''');

      await db.execute('''
        ALTER TABLE tasks
        ADD COLUMN priority TEXT NOT NULL DEFAULT "medium"
        ''');
    }

    if (oldVersion < 3) {
      await db.execute('''
        CREATE TABLE lists(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          name TEXT UNIQUE NOT NULL
        )
      ''');

      final batch = db.batch();

      for (final list in defaultLists) {
        batch.insert('lists', {
          'name': list,
        }, conflictAlgorithm: ConflictAlgorithm.ignore);
      }

      await batch.commit(noResult: true);
    }

    if (oldVersion < 4) {
      await db.execute(
        'ALTER TABLE tasks ADD COLUMN userId TEXT NOT NULL DEFAULT ""',
      );
      await db.execute(
        'ALTER TABLE tasks ADD COLUMN isSynced INTEGER NOT NULL DEFAULT 0',
      );

      await db.execute(
        'ALTER TABLE lists ADD COLUMN userId TEXT NOT NULL DEFAULT ""',
      );
      await db.execute(
        'ALTER TABLE lists ADD COLUMN isSynced INTEGER NOT NULL DEFAULT 0',
      );
    }
  }

  // ===========================
  // CREATE TASK
  // ===========================

  Future<void> addTask(Task task) async {
    final db = await database;

    await db.insert(
      'tasks',
      task.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // ===========================
  // READ TASKS
  // ===========================

  Future<List<Task>> getTasks() async {
    final db = await database;

    final result = await db.query('tasks', orderBy: 'rowid DESC');

    return result.map((map) => Task.fromMap(map)).toList();
  }

  // ===========================
  // UPDATE TASK
  // ===========================

  Future<void> updateTask(Task task) async {
    final db = await database;

    await db.update(
      'tasks',
      task.toMap(),
      where: 'id = ?',
      whereArgs: [task.id],
    );
  }

  // ===========================
  // DELETE TASK
  // ===========================

  Future<void> deleteTask(String id) async {
    final db = await database;

    await db.delete('tasks', where: 'id = ?', whereArgs: [id]);
  }

  // ===========================
  // TOGGLE COMPLETE
  // ===========================

  Future<void> toggleCompleted(Task task) async {
    await updateTask(
      task.copyWith(isCompleted: !task.isCompleted, isSynced: false),
    );
  }

  // ===========================
  // RENAME TASK LIST
  // ===========================

  Future<void> renameTaskList(String oldName, String newName) async {
    final db = await database;

    await db.transaction((txn) async {
      await txn.update(
        'tasks',
        {'taskList': newName, 'isSynced': 0},
        where: 'taskList = ?',
        whereArgs: [oldName],
      );
    });
  }

  // ===========================
  // TASK COUNT BY LIST
  // ===========================

  Future<int> getTaskCountByList(String listName) async {
    final db = await database;

    final result = await db.rawQuery(
      '''
      SELECT COUNT(*) as count
      FROM tasks
      WHERE taskList = ?
      ''',
      [listName],
    );

    return Sqflite.firstIntValue(result) ?? 0;
  }

  // ===========================
  // UNCOMPLETED TASK COUNT
  // ===========================

  Future<int> getUncompletedTaskCountByList(String listName) async {
    final db = await database;

    final result = await db.rawQuery(
      '''
      SELECT COUNT(*) as count
      FROM tasks
      WHERE taskList = ?
      AND isCompleted = 0
      ''',
      [listName],
    );

    return Sqflite.firstIntValue(result) ?? 0;
  }

  // ===========================
  // DELETE COMPLETED TASKS
  // ===========================

  Future<void> deleteCompletedTasksFromList(String listName) async {
    final db = await database;

    await db.delete(
      'tasks',
      where: '''
        taskList = ?
        AND isCompleted = 1
      ''',
      whereArgs: [listName],
    );
  }

  // ===========================
  // CLEAR USER DATA (LOGOUT)
  // ===========================

  Future<void> clearAllUserData() async {
    // 1. إغلاق الاتصال الحالي بقاعدة البيانات
    await close();

    // 2. حذف ملف قاعدة البيانات من جذوره
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'tasks.db');
    await deleteDatabase(path);

    // 3. تصفير النسخة (Instance) لكي يتم بناؤها نظيفة في المرة القادمة
    _database = null;
  }

  // ===========================
  // CLOSE DATABASE
  // ===========================

  Future<void> close() async {
    final db = _database;

    if (db != null) {
      await db.close();
    }

    _database = null;
  }
}
