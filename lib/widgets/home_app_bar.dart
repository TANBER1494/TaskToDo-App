import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/sync_provider.dart';
import '../providers/list_provider.dart';
import '../utils/task_search_delegate.dart';

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HomeAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(78);

  @override
  Widget build(BuildContext context) {
    final isSyncing = context.watch<SyncProvider>().isSyncing;
    final selectedListName = context.watch<ListProvider>().selectedList?.name ?? "All Tasks";

    return AppBar(
      elevation: 3,
      centerTitle: true,

      leading: Builder(
        builder: (context) {
          return IconButton(
            splashRadius: 22,
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },
            icon: const Icon(Icons.menu, size: 30),
          );
        },
      ),

      title: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            "Tasks",
            style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 19,
              letterSpacing: .3,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            selectedListName,
            style: TextStyle(
              color: Colors.white.withOpacity(0.8),
              fontSize: 13,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),

      actions: [
        if (isSyncing)
          Center(
            child: Padding(
              padding: const EdgeInsets.only(right: 8.0),
              child: SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  color: Colors.white.withOpacity(0.7),
                  strokeWidth: 2.5,
                ),
              ),
            ),
          ),

        IconButton(
          splashRadius: 22,
          onPressed: () {
            showSearch(
              context: context,
              delegate: TaskSearchDelegate(),
            );
          },
          icon: const Icon(Icons.search, size: 28),
        ),
        const SizedBox(width: 8),
      ],
    );
  }
}