import 'task_priority.dart';
import '../constants/default_lists.dart';

class Task {
  final String id;
  final String title;
  final String description;
  final String taskList;
  final TaskPriority priority;
  final bool isCompleted;
  
  final String userId;
  final bool isSynced;

  const Task({
    required this.id,
    required this.title,
    required this.description,
    required this.taskList,
    required this.priority,
    this.isCompleted = false,
    required this.userId,
    this.isSynced = false,
  });

  // ===========================
  // Convert Task -> Map
  // ===========================

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'taskList': taskList,
      'priority': priority.name,
      'isCompleted': isCompleted ? 1 : 0,
      'userId': userId,
      'isSynced': isSynced ? 1 : 0,
    };
  }

  // ===========================
  // Convert Map -> Task
  // ===========================

  factory Task.fromMap(Map<String, dynamic> map) {
    return Task(
      id: map['id'] as String,
      title: map['title'] as String,
      description: map['description'] as String? ?? '',
      taskList: map['taskList'] as String? ?? DefaultLists.defaultList,
      priority: TaskPriority.values.firstWhere(
        (value) => value.name == map['priority'],
        orElse: () => TaskPriority.medium,
      ),
      isCompleted: map['isCompleted'] == 1,
      userId: map['userId'] as String? ?? '',
      isSynced: map['isSynced'] == 1,
    );
  }

  // ===========================
  // CopyWith
  // ===========================

  Task copyWith({
    String? id,
    String? title,
    String? description,
    String? taskList,
    TaskPriority? priority,
    bool? isCompleted,
    String? userId,
    bool? isSynced,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      taskList: taskList ?? this.taskList,
      priority: priority ?? this.priority,
      isCompleted: isCompleted ?? this.isCompleted,
      userId: userId ?? this.userId,
      isSynced: isSynced ?? this.isSynced,
    );
  }
}