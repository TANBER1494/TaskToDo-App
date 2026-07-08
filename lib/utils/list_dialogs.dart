import 'package:flutter/material.dart';

/// ======================================
/// Delete List
/// ======================================

Future<void> showDeleteListDialog({
  required BuildContext context,
  required String listName,
  required VoidCallback onConfirm,
}) async {
  final theme = Theme.of(context);
  final textColor = theme.textTheme.bodyLarge?.color ?? Colors.black;

  await showDialog(
    context: context,
    builder: (_) {
      return AlertDialog(
        backgroundColor: theme.cardTheme.color, 
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            const Icon(Icons.delete_outline_rounded, color: Colors.redAccent),
            const SizedBox(width: 10),
            Text(
              "Delete List",
              style: TextStyle(color: textColor, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        content: Text(
          'Are you sure you want to delete "$listName"?',
          style: TextStyle(color: textColor.withOpacity(0.7)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Cancel", style: TextStyle(color: textColor)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.redAccent,
              foregroundColor: Colors.white,
            ),
            onPressed: () {
              Navigator.pop(context);
              onConfirm();
            },
            child: const Text("Delete"),
          ),
        ],
      );
    },
  );
}

/// ======================================
/// Cannot Delete/Rename & Duplicate Dialogs
/// ======================================

Future<void> _showSimpleInfoDialog({
  required BuildContext context,
  required String title,
  required String message,
}) async {
  final theme = Theme.of(context);
  final textColor = theme.textTheme.bodyLarge?.color ?? Colors.black;

  await showDialog(
    context: context,
    builder: (_) {
      return AlertDialog(
        backgroundColor: theme.cardTheme.color,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          title,
          style: TextStyle(color: textColor, fontWeight: FontWeight.bold),
        ),
        content: Text(
          message,
          style: TextStyle(color: textColor.withOpacity(0.7)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("OK", style: TextStyle(color: theme.primaryColor)),
          ),
        ],
      );
    },
  );
}

Future<void> showCannotDeleteListDialog({required BuildContext context}) async {
  await _showSimpleInfoDialog(
    context: context,
    title: "Cannot Delete",
    message:
        "This list contains unfinished tasks.\n\nComplete or remove those tasks first.",
  );
}

Future<void> showCannotRenameListDialog({required BuildContext context}) async {
  await _showSimpleInfoDialog(
    context: context,
    title: "Cannot Rename",
    message:
        "This list contains unfinished tasks.\n\nComplete or remove those tasks before renaming it.",
  );
}

Future<void> showDuplicateListDialog({required BuildContext context}) async {
  await _showSimpleInfoDialog(
    context: context,
    title: "Duplicate List",
    message: "A list with the same name already exists.",
  );
}
