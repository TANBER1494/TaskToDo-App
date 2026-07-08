import 'package:flutter/material.dart';

import '../models/task_model.dart';
import '../models/task_priority.dart';

class EditTaskProvider extends ChangeNotifier {
  // ===========================
  // Original Task
  // ===========================

  final Task originalTask;

  // ===========================
  // Controllers
  // ===========================

  late final TextEditingController titleController;
  late final TextEditingController descriptionController;

  // ===========================
  // Constructor
  // ===========================

  EditTaskProvider({
    required this.originalTask,
  }) {
    titleController = TextEditingController(
      text: originalTask.title,
    );

    descriptionController = TextEditingController(
      text: originalTask.description,
    );

    _selectedList = originalTask.taskList;
    _priority = originalTask.priority;

    titleController.addListener(_onFormChanged);
    descriptionController.addListener(_onFormChanged);
  }

  void _onFormChanged() {
    notifyListeners();
  }

  // ===========================
  // Task List
  // ===========================

  late String _selectedList;

  String get selectedList => _selectedList;

  void changeTaskList(String value) {
    if (_selectedList == value) return;

    _selectedList = value;

    notifyListeners();
  }

  // ===========================
  // Priority
  // ===========================

  late TaskPriority _priority;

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
  // Has Changes
  // ===========================

  bool get hasChanges {
    return titleController.text.trim() != originalTask.title ||
        descriptionController.text.trim() != originalTask.description ||
        selectedList != originalTask.taskList ||
        priority != originalTask.priority;
  }

  // ===========================
  // Updated Task
  // ===========================

  Task buildUpdatedTask() {
    return originalTask.copyWith(
      title: titleController.text.trim(),
      description: descriptionController.text.trim(),
      taskList: selectedList,
      priority: priority,
    );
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