import 'package:flutter/material.dart';
import '../models/task_priority.dart';
import 'priority_selector.dart';
import 'save_task_button.dart';
import 'task_description_field.dart';
import 'task_list_dropdown.dart';
import 'task_title_field.dart';

class TaskForm extends StatelessWidget {
  final TextEditingController titleController;
  final TextEditingController descriptionController;
  final List<String> taskLists;
  final String selectedList;
  final TaskPriority selectedPriority;
  final ValueChanged<String?> onListChanged;
  final ValueChanged<TaskPriority> onPriorityChanged;
  final bool canSave;
  final VoidCallback onSave;
  final String buttonText;

  const TaskForm({
    super.key,
    required this.titleController,
    required this.descriptionController,
    required this.taskLists,
    required this.selectedList,
    required this.selectedPriority,
    required this.onListChanged,
    required this.onPriorityChanged,
    required this.canSave,
    required this.onSave,
    required this.buttonText,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TaskTitleField(controller: titleController),
        const SizedBox(height: 20),
        TaskListDropdown(
          items: taskLists,
          value: selectedList,
          onChanged: onListChanged,
        ),
        const SizedBox(height: 20),
        TaskDescriptionField(controller: descriptionController),
        const SizedBox(height: 24),
        PrioritySelector(
          selectedPriority: selectedPriority,
          onChanged: onPriorityChanged,
        ),
        const Spacer(),
        SaveTaskButton(
          enabled: canSave,
          onPressed: onSave,
          text: buttonText,
        ),
      ],
    );
  }
}