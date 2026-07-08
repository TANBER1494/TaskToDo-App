import 'package:flutter/material.dart';

import '../models/task_priority.dart';
import '../constants/default_lists.dart';

class AddTaskProvider extends ChangeNotifier {
  // ===========================
  // Controllers
  // ===========================

  final TextEditingController titleController =
      TextEditingController();

  final TextEditingController descriptionController =
      TextEditingController();

  AddTaskProvider() {
    // إعادة بناء الـ UI أثناء الكتابة
    titleController.addListener(_onFormChanged);
    descriptionController.addListener(_onFormChanged);
  }

  void _onFormChanged() {
    notifyListeners();
  }

  // ===========================
  // Selected Task List
  // ===========================

  String _selectedList = DefaultLists.defaultList;

  String get selectedList => _selectedList;

  void changeTaskList(String value) {
    if (_selectedList == value) return;

    _selectedList = value;

    notifyListeners();
  }

  // ===========================
  // Priority
  // ===========================

  TaskPriority _priority = TaskPriority.medium;

  TaskPriority get priority => _priority;

  void changePriority(TaskPriority value) {
    if (_priority == value) return;

    _priority = value;

    notifyListeners();
  }

  // ===========================
  // Validation
  // ===========================

  bool get isTitleValid =>
      titleController.text.trim().isNotEmpty;

  bool get canSave => isTitleValid;

  // ===========================
  // Reset Form
  // ===========================

  void clear() {
    titleController.clear();
    descriptionController.clear();

    _selectedList = DefaultLists.defaultList;
    _priority = TaskPriority.medium;

    notifyListeners();
  }

  // ===========================
  // Dispose
  // ===========================

  @override
  void dispose() {
    titleController.removeListener(_onFormChanged);
    descriptionController.removeListener(_onFormChanged);

    titleController.dispose();
    descriptionController.dispose();

    super.dispose();
  }
}