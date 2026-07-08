import 'package:flutter/material.dart';

class TaskDescriptionField extends StatefulWidget {
  final TextEditingController controller;
  final ValueChanged<String>? onChanged;
  final int maxLines;

  const TaskDescriptionField({
    super.key,
    required this.controller,
    this.onChanged,
    this.maxLines = 5,
  });

  @override
  State<TaskDescriptionField> createState() => _TaskDescriptionFieldState();
}

class _TaskDescriptionFieldState extends State<TaskDescriptionField> {
  late final FocusNode _focusNode;
  bool _hasFocus = false;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    _focusNode.addListener(() {
      if (!mounted) return;
      setState(() {
        _hasFocus = _focusNode.hasFocus;
      });
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textColor = theme.textTheme.bodyLarge?.color ?? Colors.black;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      curve: Curves.easeOut,
      decoration: BoxDecoration(
        color: theme.cardTheme.color,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: _hasFocus ? theme.primaryColor : theme.dividerColor.withOpacity(0.2),
          width: 1.4,
        ),
      ),
      child: TextField(
        controller: widget.controller,
        focusNode: _focusNode,
        onChanged: widget.onChanged,
        keyboardType: TextInputType.multiline,
        textInputAction: TextInputAction.newline,
        minLines: widget.maxLines,
        maxLines: widget.maxLines,
        style: TextStyle(
          color: textColor, 
          fontSize: 17,
          fontWeight: FontWeight.w400,
        ),
        cursorColor: theme.primaryColor,
        decoration: InputDecoration(
          hintText: "Description (optional)",
          hintStyle: TextStyle(
            color: textColor.withOpacity(0.4),
            fontSize: 16,
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 22,
            vertical: 18,
          ),
        ),
      ),
    );
  }
}