import 'package:flutter/material.dart';

class SaveTaskButton extends StatelessWidget {
  final bool enabled;
  final VoidCallback? onPressed;
  final String text;

  const SaveTaskButton({
    super.key,
    required this.enabled,
    required this.onPressed,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: enabled ? onPressed : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: theme.primaryColor,
          disabledBackgroundColor: theme.disabledColor.withOpacity(0.15),
          foregroundColor: Colors.white,
          disabledForegroundColor: theme.textTheme.bodyLarge?.color?.withOpacity(0.5),
          elevation: enabled ? 4 : 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}