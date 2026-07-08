import 'package:flutter/material.dart';
import '../models/list_model.dart';

class DrawerTile extends StatelessWidget {
  final TaskList taskList;
  final bool selected;
  final int taskCount;
  final VoidCallback onTap;

  const DrawerTile({
    super.key,
    required this.taskList,
    required this.selected,
    required this.taskCount,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isAllTasks = taskList.id == 0;
    final isFinishedTasks = taskList.id == -1;
    final isSystemList = isAllTasks || isFinishedTasks;

    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final textColor = theme.textTheme.bodyLarge?.color ?? (isDark ? Colors.white : Colors.black);
    
    final iconColor = selected 
        ? theme.primaryColor 
        : (isDark ? Colors.white70 : Colors.black54);

    return Padding(
      padding: EdgeInsets.only(
        left: isSystemList ? 8.0 : 16.0,
        right: 16.0,
        top: 2,
        bottom: 2,
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeInOut,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: selected ? theme.primaryColor.withOpacity(0.15) : Colors.transparent,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                Icon(
                  isFinishedTasks
                      ? Icons.task_alt_rounded
                      : (isAllTasks ? Icons.all_inbox_rounded : Icons.list_alt_rounded),
                  color: iconColor,
                  size: isSystemList ? 28 : 25,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    taskList.name,
                    style: TextStyle(
                      color: selected ? theme.primaryColor : textColor.withOpacity(0.9),
                      fontSize: 15,
                      fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                    ),
                  ),
                ),
                _Badge(count: taskCount, selected: selected),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  final int count;
  final bool selected;

  const _Badge({required this.count, required this.selected});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: 34,
      height: 34,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: selected ? theme.primaryColor : theme.dividerColor.withOpacity(0.1),
      ),
      alignment: Alignment.center,
      child: Text(
        "$count",
        style: TextStyle(
          color: selected ? Colors.white : (isDark ? Colors.white70 : Colors.black54),
          fontWeight: FontWeight.bold,
          fontSize: 13,
        ),
      ),
    );
  }
}