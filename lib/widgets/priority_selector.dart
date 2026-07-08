import 'package:flutter/material.dart';
import '../models/task_priority.dart';

class PrioritySelector extends StatelessWidget {
  final TaskPriority selectedPriority;
  final ValueChanged<TaskPriority> onChanged;

  const PrioritySelector({
    super.key,
    required this.selectedPriority,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _PriorityChip(
            label: "Low",
            icon: Icons.keyboard_double_arrow_down_rounded,
            color: Colors.green,
            selected: selectedPriority == TaskPriority.low,
            onTap: () => onChanged(TaskPriority.low),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _PriorityChip(
            label: "Medium",
            icon: Icons.remove,
            color: Colors.orange,
            selected: selectedPriority == TaskPriority.medium,
            onTap: () => onChanged(TaskPriority.medium),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _PriorityChip(
            label: "High",
            icon: Icons.keyboard_double_arrow_up_rounded,
            color: Colors.redAccent,
            selected: selectedPriority == TaskPriority.high,
            onTap: () => onChanged(TaskPriority.high),
          ),
        ),
      ],
    );
  }
}

class _PriorityChip extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final bool selected;
  final VoidCallback onTap;

  const _PriorityChip({
    required this.label,
    required this.icon,
    required this.color,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textColor = theme.textTheme.bodyLarge?.color ?? Colors.black;

    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeInOut,
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            color: selected ? color.withOpacity(0.18) : theme.cardTheme.color,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: selected ? color : theme.dividerColor.withOpacity(0.1),
              width: 1.4,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                color: color,
                size: 24,
              ),
              const SizedBox(height: 8),
              Text(
                label,
                style: TextStyle(
                  color: selected ? color : textColor.withOpacity(0.8),
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}