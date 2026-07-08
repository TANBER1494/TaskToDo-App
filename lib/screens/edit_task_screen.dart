import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/task_model.dart';
import '../providers/edit_task_provider.dart';
import '../providers/task_provider.dart';
import '../providers/list_provider.dart';
import '../widgets/add_task_app_bar.dart';
import '../widgets/task_form.dart';

class EditTaskScreen extends StatelessWidget {
  final Task task;

  const EditTaskScreen({
    super.key,
    required this.task,
  });

  Future<void> _updateTask(
    BuildContext context,
    EditTaskProvider provider,
  ) async {
    if (!provider.canSave) return;

    if (!provider.hasChanges) {
      Navigator.pop(context);
      return;
    }

    try {
      final updatedTask = provider.buildUpdatedTask();

      await context.read<TaskProvider>().updateTask(updatedTask);

      if (context.mounted) {
        Navigator.pop(context);
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Failed to update task\n$e"),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => EditTaskProvider(originalTask: task),
      child: Consumer<EditTaskProvider>(
        builder: (context, provider, child) {
          final lists = context
              .watch<ListProvider>()
              .lists
              .where((e) => e.id != ListProvider.allTasksId)
              .map((e) => e.name)
              .toList();

          if (lists.isNotEmpty && !lists.contains(provider.selectedList)) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              provider.changeTaskList(lists.first);
            });
          }

          return Scaffold(
            appBar: const AddTaskAppBar(),
            body: Container(
              width: double.infinity,
              height: double.infinity,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage("assets/bg_pattern.png"),
                  fit: BoxFit.cover,
                  opacity: 0.05,
                ),
              ),
              child: SafeArea(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    return SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          minHeight: constraints.maxHeight,
                        ),
                        child: IntrinsicHeight(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 22,
                              vertical: 18,
                            ),
                            child: TaskForm(
                              titleController: provider.titleController,
                              descriptionController: provider.descriptionController,
                              taskLists: lists,
                              selectedList: provider.selectedList,
                              selectedPriority: provider.priority,
                              onListChanged: (value) {
                                if (value != null) {
                                  provider.changeTaskList(value);
                                }
                              },
                              onPriorityChanged: provider.changePriority,
                              canSave: provider.canSave && lists.isNotEmpty,
                              onSave: () => _updateTask(context, provider),
                              buttonText: "Update Task",
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}