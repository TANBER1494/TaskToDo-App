import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/task_model.dart';
import '../providers/task_provider.dart';
import '../screens/edit_task_screen.dart';
import '../widgets/task_card.dart';
import '../utils/dialogs.dart';

class TaskSearchDelegate extends SearchDelegate<Task?> {
  
  @override
  ThemeData appBarTheme(BuildContext context) {
    final theme = Theme.of(context);
    return theme.copyWith(
      appBarTheme: theme.appBarTheme.copyWith(
        elevation: 0,
      ),
      inputDecorationTheme: const InputDecorationTheme(
        border: InputBorder.none,
      ),
    );
  }

  @override
  String get searchFieldLabel => "Search tasks...";

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      if (query.isNotEmpty)
        IconButton(
          icon: const Icon(Icons.clear),
          onPressed: () {
            query = '';
          },
        ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 22),
      onPressed: () {
        close(context, null);
      },
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    return _buildSearchResults(context);
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    return _buildSearchResults(context);
  }

  Widget _buildSearchResults(BuildContext context) {
    final taskProvider = context.read<TaskProvider>();
    final allTasks = taskProvider.allTasks;

    final results = allTasks.where((task) {
      final taskTitle = task.title.toLowerCase();
      final taskDesc = task.description.toLowerCase();
      final searchQuery = query.toLowerCase();

      return taskTitle.contains(searchQuery) || taskDesc.contains(searchQuery);
    }).toList();

    if (query.isEmpty) {
      return _buildMessage(context, "Type to search tasks");
    }

    if (results.isEmpty) {
      return _buildMessage(context, "No tasks found");
    }

    return Container(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: ListView.builder(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(16),
        itemCount: results.length,
        itemBuilder: (context, index) {
          final task = results[index];
          return TaskCard(
            task: task,
            onCompletedChanged: (_) async {
              await taskProvider.toggleCompleted(task);
            },
            onTap: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => EditTaskScreen(task: task)),
              );
              if (!context.mounted) return;
              await taskProvider.fetchTasks();
            },
            onEdit: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => EditTaskScreen(task: task)),
              );
              if (!context.mounted) return;
              await taskProvider.fetchTasks();
            },
            onDelete: () {
              showDeleteTaskDialog(
                context: context,
                taskTitle: task.title,
                onConfirm: () async {
                  await taskProvider.deleteTask(task.id);
                  if (!context.mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Task deleted successfully")),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildMessage(BuildContext context, String message) {
    final textColor = Theme.of(context).textTheme.bodyLarge?.color;
    return Container(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: Center(
        child: Text(
          message,
          style: TextStyle(
            fontSize: 16,
            color: textColor?.withOpacity(0.5),
          ),
        ),
      ),
    );
  }
}