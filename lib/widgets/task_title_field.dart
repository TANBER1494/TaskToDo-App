import 'package:flutter/material.dart';

class TaskTitleField extends StatefulWidget {
  final TextEditingController controller;
  final ValueChanged<String>? onChanged;

  const TaskTitleField({
    super.key,
    required this.controller,
    this.onChanged,
  });

  @override
  State<TaskTitleField> createState() => _TaskTitleFieldState();
}

class _TaskTitleFieldState extends State<TaskTitleField> {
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
        textInputAction: TextInputAction.next,
        style: TextStyle(
          color: textColor, 
          fontSize: 18,
          fontWeight: FontWeight.w500,
        ),
        cursorColor: theme.primaryColor,
        decoration: InputDecoration(
          hintText: "What needs to be done?",
          hintStyle: TextStyle(
            color: textColor.withOpacity(0.4), // تلميح خفيف ومتناسب
            fontSize: 17,
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 22,
            vertical: 20,
          ),
        ),
      ),
    );
  }
}