import 'package:flutter/material.dart';

import '../models/task_model.dart';
import '../services/database_service.dart';

class TaskProvider extends ChangeNotifier {
  static const String allTasksKey = 'All Tasks';
  static const String finishedTasksKey = 'Finished Tasks'; 

  final DatabaseService _database = DatabaseService.instance;

  List<Task> _allTasks = [];
  String _selectedList = allTasksKey;
  bool _isLoading = false;

  bool get isLoading => _isLoading;
  String get selectedList => _selectedList;
  List<Task> get allTasks => List.unmodifiable(_allTasks);

  List<Task> get tasks {
    if (_selectedList == finishedTasksKey) {
      return List.unmodifiable(_allTasks.where((task) => task.isCompleted));
    }

    final activeTasks = _allTasks.where((task) => !task.isCompleted);

    if (_selectedList == allTasksKey) {
      return List.unmodifiable(activeTasks);
    }

    return List.unmodifiable(
      activeTasks.where((task) => task.taskList == _selectedList),
    );
  }

  Future<void> fetchTasks() async {
    _isLoading = true;
    notifyListeners();

    _allTasks = await _database.getTasks();

    _allTasks.sort((a, b) {
      if (a.isCompleted != b.isCompleted) {
        return a.isCompleted ? 1 : -1;
      }
      return b.priority.index.compareTo(a.priority.index);
    });

    _isLoading = false;
    notifyListeners();
  }

  void selectList(String listName) {
    if (_selectedList == listName) return;
    _selectedList = listName;
    notifyListeners();
  }

  Future<void> addTask(Task task) async {
    await _database.addTask(task);
    await fetchTasks();
  }

  Future<void> updateTask(Task task) async {
    await _database.updateTask(task);
    await fetchTasks();
  }

  Future<void> deleteTask(String id) async {
    await _database.deleteTask(id);
    await fetchTasks();
  }

  Future<void> toggleCompleted(Task task) async {
    await _database.toggleCompleted(task);
    await fetchTasks();
  }

  int get totalTaskCount => _allTasks.length;
  int get totalCompletedCount => _allTasks.where((e) => e.isCompleted).length;
  int get totalActiveCount => _allTasks.where((e) => !e.isCompleted).length;

  int taskCount(String listName) {
    if (listName == allTasksKey) return totalActiveCount;
    if (listName == finishedTasksKey) return totalCompletedCount;
    
    return _allTasks.where((task) => task.taskList == listName && !task.isCompleted).length;
  }

  bool isEmptyList(String listName) {
    return taskCount(listName) == 0;
  }

  Task? getById(String id) {
    try {
      return _allTasks.firstWhere((task) => task.id == id);
    } catch (_) {
      return null;
    }
  }

  Future<void> refresh() async {
    await fetchTasks();
  }
}