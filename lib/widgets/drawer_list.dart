import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/list_provider.dart';
import '../providers/task_provider.dart';
import 'drawer_tile.dart';

class DrawerList extends StatefulWidget {
  const DrawerList({super.key});

  @override
  State<DrawerList> createState() => _DrawerListState();
}

class _DrawerListState extends State<DrawerList> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await context.read<ListProvider>().fetchLists();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer2<ListProvider, TaskProvider>(
      builder: (context, listProvider, taskProvider, child) {
        return ListView.builder(
          padding: EdgeInsets.zero,
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: listProvider.lists.length,
          itemBuilder: (context, index) {
            final list = listProvider.lists[index];

            return DrawerTile(
              taskList: list,
              selected: list.id == listProvider.selectedListId,
              taskCount: taskProvider.taskCount(list.name),
              onTap: () {
                listProvider.selectList(list.id);
                taskProvider.selectList(list.name);
                Navigator.pop(context);
              },
            );
          },
        );
      },
    );
  }
}