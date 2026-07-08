import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';

import '../models/task_model.dart';
import '../providers/add_task_provider.dart';
import '../providers/list_provider.dart';
import '../providers/task_provider.dart';
import '../providers/auth_provider.dart'; 

import '../widgets/add_task_app_bar.dart';
import '../widgets/priority_selector.dart';
import '../widgets/save_task_button.dart';
import '../widgets/task_description_field.dart';
import '../widgets/task_list_dropdown.dart';
import '../widgets/task_title_field.dart';

class AddTaskScreen extends StatelessWidget {
  const AddTaskScreen({
    super.key,
  });

  Future<void> _saveTask(BuildContext context) async {
    final addTaskProvider = context.read<AddTaskProvider>();
    final taskProvider = context.read<TaskProvider>();
    final authProvider = context.read<AuthProvider>(); 
    final currentUserId = authProvider.user?.uid ?? "";

    if (!addTaskProvider.canSave) return;

    try {
      final task = Task(
        id: const Uuid().v4(),
        title: addTaskProvider.titleController.text.trim(),
        description: addTaskProvider.descriptionController.text.trim(),
        taskList: addTaskProvider.selectedList,
        priority: addTaskProvider.priority,
        isCompleted: false,
        userId: currentUserId,
      );

      await taskProvider.addTask(task);
      addTaskProvider.clear();

      if (context.mounted) {
        Navigator.pop(context);
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              "Failed to save task\n$e",
            ),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AddTaskProvider>();
    
    final lists = context
        .watch<ListProvider>()
        .lists
        .where((e) => e.id > 0) 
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
            opacity: .05, 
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
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TaskTitleField(
                            controller: provider.titleController,
                          ),
                          const SizedBox(height: 20),
                          
                          TaskListDropdown(
                            items: lists,
                            value: provider.selectedList,
                            onChanged: (value) {
                              if (value != null) {
                                provider.changeTaskList(value);
                              }
                            },
                          ),
                          const SizedBox(height: 20),
                          
                          TaskDescriptionField(
                            controller: provider.descriptionController,
                          ),
                          const SizedBox(height: 24),
                          
                          PrioritySelector(
                            selectedPriority: provider.priority,
                            onChanged: provider.changePriority,
                          ),
                          
                          if (lists.isEmpty)
                            const Padding(
                              padding: EdgeInsets.only(top: 16),
                              child: Text(
                                "Create a task list first.",
                                style: TextStyle(
                                  color: Colors.grey, 
                                  fontSize: 15,
                                ),
                              ),
                            ),
                            
                          const Spacer(),
                          
                          const SizedBox(height: 16), 
                          
                          SaveTaskButton(
                            enabled: provider.canSave && lists.isNotEmpty,
                            onPressed: () => _saveTask(context),
                            text: "Save Task",
                          ),
                        ],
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
  }
}