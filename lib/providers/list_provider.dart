import 'package:flutter/material.dart';

import '../models/list_model.dart';
import '../services/list_database_service.dart';

class ListProvider extends ChangeNotifier {
  static const int allTasksId = 0;
  static const String allTasksName = "All Tasks";

  static const int finishedTasksId = -1;
  static const String finishedTasksName = "Finished Tasks";

  final ListDatabaseService _database = ListDatabaseService.instance;

  List<TaskList> _lists = [];
  int _selectedListId = allTasksId;
  bool _isLoading = false;

  List<TaskList> get lists => List.unmodifiable(_lists);
  bool get isLoading => _isLoading;
  int get selectedListId => _selectedListId;

  TaskList? get selectedList {
    if (_lists.isEmpty) return null;
    try {
      return _lists.firstWhere((list) => list.id == _selectedListId);
    } catch (_) {
      return _lists.first;
    }
  }

  Future<void> fetchLists() async {
    _isLoading = true;
    notifyListeners();

    final databaseLists = await _database.getLists();

    _lists = [
      const TaskList(id: allTasksId, name: allTasksName, userId: ""),
      ...databaseLists, 
      const TaskList(id: finishedTasksId, name: finishedTasksName, userId: ""),
    ];

    if (!_lists.any((e) => e.id == _selectedListId)) {
      _selectedListId = allTasksId;
    }

    _isLoading = false;
    notifyListeners();
  }

  void selectList(int id) {
    if (_selectedListId == id) return;
    _selectedListId = id;
    notifyListeners();
  }

  Future<bool> addList(String name) async {
    final success = await _database.addList(name);
    if (success) await fetchLists();
    return success;
  }

  Future<bool> renameList(int id, String newName) async {
    if (id <= 0) return false; 
    final success = await _database.renameList(id, newName);
    if (success) await fetchLists();
    return success;
  }

  Future<void> deleteList(int id) async {
    if (id <= 0) return; 
    await _database.deleteList(id);
    await fetchLists();

    if (!_lists.any((e) => e.id == _selectedListId)) {
      _selectedListId = allTasksId;
    }
    notifyListeners();
  }

  Future<bool> canDelete(String listName) {
    if (listName == allTasksName || listName == finishedTasksName) return Future.value(false);
    return _database.canDeleteList(listName);
  }

  Future<bool> canRename(String listName) {
    if (listName == allTasksName || listName == finishedTasksName) return Future.value(false);
    return _database.canRenameList(listName);
  }

  bool containsName(String name) {
    return _lists.any((e) => e.name.trim().toLowerCase() == name.trim().toLowerCase());
  }

  Future<void> refresh() async {
    await fetchLists();
  }
}