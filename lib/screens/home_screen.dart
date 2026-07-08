import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/task_provider.dart';
import '../providers/list_provider.dart';
import '../widgets/custom_drawer.dart';
import '../widgets/empty_state_card.dart';
import '../widgets/home_app_bar.dart';
import '../widgets/task_card.dart';
import '../utils/dialogs.dart';
import 'add_task_screen.dart';
import 'edit_task_screen.dart';
import '../providers/auth_provider.dart';
import '../providers/sync_provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await context.read<ListProvider>().fetchLists();
      await context.read<TaskProvider>().fetchTasks();

      final provider = context.read<ListProvider>();

      if (provider.selectedList != null) {
        context.read<TaskProvider>().selectList(provider.selectedList!.name);
      }

      if (context.mounted) {
        context.read<SyncProvider>().performSync(context);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const CustomDrawer(),
      appBar: const HomeAppBar(),

      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/bg_pattern.png"),
            fit: BoxFit.cover,
            opacity: 0.05,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Consumer<TaskProvider>(
            builder: (context, provider, child) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Today",
                    style: TextStyle(
                      color: Theme.of(context).textTheme.titleLarge?.color,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 15),

                  if (provider.tasks.isEmpty) const EmptyStateCard(),

                  const SizedBox(height: 24),

                  Text(
                    "Tasks",
                    style: TextStyle(
                      color: Theme.of(context).textTheme.titleMedium?.color,
                      fontSize: 16,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Expanded(
                    child: ListView.builder(
                      physics: const BouncingScrollPhysics(),
                      itemCount: provider.tasks.length,
                      itemBuilder: (context, index) {
                        final task = provider.tasks[index];

                        return TaskCard(
                          task: task,
                          onCompletedChanged: (_) async {
                            await provider.toggleCompleted(task);
                          },
                          onTap: () async {
                            await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => EditTaskScreen(task: task),
                              ),
                            );

                            if (!context.mounted) return;
                            await provider.fetchTasks();
                          },
                          onEdit: () async {
                            await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => EditTaskScreen(task: task),
                              ),
                            );

                            if (!context.mounted) return;
                            await provider.fetchTasks();
                          },
                          onDelete: () {
                            Future.delayed(
                              const Duration(milliseconds: 150),
                              () {
                                if (!context.mounted) return;

                                showDeleteTaskDialog(
                                  context: context,
                                  taskTitle: task.title,
                                  onConfirm: () async {
                                    await provider.deleteTask(task.id);

                                    if (!context.mounted) return;

                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                          "Task deleted successfully",
                                        ),
                                      ),
                                    );
                                  },
                                );
                              },
                            );
                          },
                        );
                      },
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddTaskScreen()),
          );
        },
        child: const Icon(Icons.add, size: 30),
      ),
    );
  }
}
