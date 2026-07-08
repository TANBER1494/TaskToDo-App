import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/auth_provider.dart';
import '../providers/sync_provider.dart';
import '../providers/theme_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userEmail = context.watch<AuthProvider>().user?.email ?? "Guest";
    final isSyncing = context.watch<SyncProvider>().isSyncing;
    final isDarkMode = context.watch<ThemeProvider>().isDarkMode;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        elevation: 0,
      ),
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
        child: ListView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.all(16),
          children: [
            // ===========================
            // 1. Account Section
            // ===========================
            _buildSectionHeader(context, 'Account'),
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: Theme.of(context).primaryColor,
                  child: const Icon(Icons.person, color: Colors.white),
                ),
                title: Text(
                  userEmail,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: const Text("Logged in"),
              ),
            ),
            const SizedBox(height: 20),

            // ===========================
            // 2. Appearance Section
            // ===========================
            _buildSectionHeader(context, 'Appearance'),
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: SwitchListTile(
                title: const Text(
                  'Dark Mode',
                  style: TextStyle(fontWeight: FontWeight.w500),
                ),
                subtitle: const Text('Toggle between light and dark themes'),
                secondary: Icon(
                  isDarkMode ? Icons.dark_mode : Icons.light_mode,
                  color: isDarkMode ? Colors.blue : Colors.orange,
                ),
                value: isDarkMode,
                onChanged: (value) {
                  context.read<ThemeProvider>().toggleTheme();
                },
              ),
            ),
            const SizedBox(height: 20),

            // ===========================
            // 3. Data & Sync Section
            // ===========================
            _buildSectionHeader(context, 'Data & Sync'),
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: ListTile(
                leading: const Icon(Icons.cloud_sync, color: Colors.blue),
                title: const Text(
                  'Force Sync',
                  style: TextStyle(fontWeight: FontWeight.w500),
                ),
                subtitle: const Text('Sync local data with Firebase manually'),
                trailing: isSyncing
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: isSyncing
                    ? null
                    : () async {
                        await context.read<SyncProvider>().performSync();
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Sync completed!')),
                          );
                        }
                      },
              ),
            ),
            const SizedBox(height: 20),

            // ===========================
            // 4. About Section
            // ===========================
            _buildSectionHeader(context, 'About'),
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: const Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Task & To-Do App",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 8),
                    Text("Version 1.0.0"),
                    SizedBox(height: 16),
                    Text(
                      "Developed by Moneeb Sadeq",
                      style: TextStyle(
                        color: Colors.grey,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 8, bottom: 8),
      child: Text(
        title.toUpperCase(),
        style: TextStyle(
          color: Theme.of(context).textTheme.bodyLarge?.color?.withOpacity(0.6) ?? Colors.grey,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.2,
          fontSize: 13,
        ),
      ),
    );
  }
}