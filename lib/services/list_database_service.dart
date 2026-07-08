import 'package:sqflite/sqflite.dart';

import '../models/list_model.dart';
import 'database_service.dart';

class ListDatabaseService {
  ListDatabaseService._();

  static final ListDatabaseService instance =
      ListDatabaseService._();

  // ===========================
  // READ
  // ===========================

  Future<List<TaskList>> getLists() async {
    final Database db =
        await DatabaseService.instance.database;

    final result = await db.query(
      'lists',
      orderBy: 'id ASC',
    );

    return result
        .map((e) => TaskList.fromMap(e))
        .toList();
  }

// ===========================
// CREATE
// ===========================

Future<bool> addList(String name) async {
  final Database db =
      await DatabaseService.instance.database;

  final trimmedName = name.trim();

  if (trimmedName.isEmpty) {
    return false;
  }

  final existing = await db.query(
    'lists',
    where: 'LOWER(name) = LOWER(?)',
    whereArgs: [trimmedName],
  );

  if (existing.isNotEmpty) {
    return false;
  }

  await db.insert(
    'lists',
    {
      'name': trimmedName,
      'userId': '',
      'isSynced': 0, 
    },
    conflictAlgorithm: ConflictAlgorithm.abort,
  );

  return true;
}

// ===========================
// UPDATE
// ===========================

Future<bool> renameList(
  int id,
  String newName,
) async {
  final Database db =
      await DatabaseService.instance.database;

  final trimmedName = newName.trim();

  if (trimmedName.isEmpty) {
    return false;
  }

  final existing = await db.query(
    'lists',
    where: 'LOWER(name)=LOWER(?) AND id != ?',
    whereArgs: [trimmedName, id],
  );

  if (existing.isNotEmpty) {
    return false;
  }

  await db.update(
    'lists',
    {
      'name': trimmedName,
      'isSynced': 0,
    },
    where: 'id = ?',
    whereArgs: [id],
  );

  return true;
}

  // ===========================
  // DELETE
  // ===========================

  Future<void> deleteList(int id) async {
    final Database db =
        await DatabaseService.instance.database;

    await db.delete(
      'lists',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // ===========================
  // CHECK DELETE
  // ===========================

  Future<bool> canDeleteList(
    String listName,
  ) async {
    final Database db =
        await DatabaseService.instance.database;

    final result = await db.rawQuery(
      '''
      SELECT COUNT(*) count
      FROM tasks
      WHERE taskList = ?
      AND isCompleted = 0
      ''',
      [listName],
    );

    final count =
        Sqflite.firstIntValue(result) ?? 0;

    return count == 0;
  }

  // ===========================
  // CHECK RENAME
  // ===========================

  Future<bool> canRenameList(
    String listName,
  ) async {
    final Database db =
        await DatabaseService.instance.database;

    final result = await db.rawQuery(
      '''
      SELECT COUNT(*) count
      FROM tasks
      WHERE taskList = ?
      AND isCompleted = 0
      ''',
      [listName],
    );

    final count =
        Sqflite.firstIntValue(result) ?? 0;

    return count == 0;
  }


// ===========================
// TASK COUNT
// ===========================

Future<int> taskCount(String listName) async {
  final Database db =
      await DatabaseService.instance.database;

  final result = await db.rawQuery(
    '''
    SELECT COUNT(*) AS count
    FROM tasks
    WHERE taskList = ?
    ''',
    [listName],
  );

  return Sqflite.firstIntValue(result) ?? 0;
}

  // ===========================
  // EXISTS
  // ===========================

  Future<bool> exists(
    String name,
  ) async {
    final Database db =
        await DatabaseService.instance.database;

    final result = await db.query(
      'lists',
      where: 'LOWER(name)=LOWER(?)',
      whereArgs: [name.trim()],
    );

    return result.isNotEmpty;
  }
}