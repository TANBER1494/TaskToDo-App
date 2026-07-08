import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../screens/edit_lists_screen.dart';
import '../screens/settings_screen.dart';
import '../providers/auth_provider.dart';
import '../providers/theme_provider.dart';

import '../services/database_service.dart';
import '../providers/task_provider.dart';
import '../providers/list_provider.dart';

class DrawerFooter extends StatelessWidget {
  const DrawerFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = context.watch<ThemeProvider>().isDarkMode;
    final dividerColor = Theme.of(context).dividerColor.withOpacity(0.1);

    return Column(
      children: [
        Divider(color: dividerColor, height: 1),

        _DrawerFooterTile(
          icon: Icons.edit_outlined,
          title: "Edit Lists",
          onTap: () {
            Navigator.pop(context);
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const EditListsScreen()),
            );
          },
        ),

        Divider(color: dividerColor, height: 1),

        _DrawerFooterTile(
          icon: Icons.settings_outlined,
          title: "Settings",
          onTap: () {
            Navigator.pop(context);
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const SettingsScreen()),
            );
          },
        ),

        Divider(color: dividerColor, height: 1),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 8), 
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextButton.icon(
                style: TextButton.styleFrom(
                  foregroundColor: Colors.redAccent,
                  padding: EdgeInsets.zero,
                ),
                icon: const Icon(Icons.logout, size: 24),
                label: const Text(
                  "Logout",
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                ),
                onPressed: () async {
                  Navigator.pop(context);
                  
                  await DatabaseService.instance.clearAllUserData();
                  
                  await context.read<AuthProvider>().signOut();
                  
                  if (context.mounted) {
                    await context.read<TaskProvider>().fetchTasks();
                    await context.read<ListProvider>().fetchLists();
                  }
                },
              ),

              IconButton(
                icon: Icon(
                  isDarkMode ? Icons.light_mode : Icons.dark_mode,
                  color: isDarkMode ? Colors.orange : Colors.blue,
                  size: 26,
                ),
                onPressed: () {
                  context.read<ThemeProvider>().toggleTheme();
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _DrawerFooterTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const _DrawerFooterTile({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final textColor = Theme.of(context).textTheme.bodyLarge?.color;
    
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
          child: Row(
            children: [
              Icon(icon, color: textColor?.withOpacity(0.7), size: 24),
              const SizedBox(width: 20),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    color: textColor,
                    fontSize: 16, 
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}