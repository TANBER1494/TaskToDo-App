import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/list_provider.dart';
import '../providers/task_provider.dart';
import '../models/list_model.dart';
import '../widgets/list_tile_card.dart';
import '../widgets/list_name_bottom_sheet.dart';
import '../utils/list_dialogs.dart';

class EditListsScreen extends StatefulWidget {
  const EditListsScreen({super.key});

  @override
  State<EditListsScreen> createState() => _EditListsScreenState();
}

class _EditListsScreenState extends State<EditListsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await context.read<ListProvider>().refresh();
      await context.read<TaskProvider>().refresh();
    });
  }

  Future<void> _showCreateSheet() async {
    final provider = context.read<ListProvider>();

    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) {
        return ListNameBottomSheet(
          title: "Create List",
          buttonText: "Create",
          initialValue: "",
          onSave: (name) async {
            if (provider.containsName(name)) {
              if (!mounted) return;
              showDuplicateListDialog(context: context);
              return;
            }
            await provider.addList(name);
          },
        );
      },
    );
  }

  Future<void> _renameList(TaskList list) async {
    final provider = context.read<ListProvider>();
    final canRename = await provider.canRename(list.name);

    if (!mounted) return;

    if (!canRename) {
      showCannotRenameListDialog(context: context);
      return;
    }

    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) {
        return ListNameBottomSheet(
          title: "Rename List",
          buttonText: "Save",
          initialValue: list.name,
          onSave: (newName) async {
            if (provider.containsName(newName) &&
                newName.toLowerCase() != list.name.toLowerCase()) {
              if (!mounted) return;
              showDuplicateListDialog(context: context);
              return;
            }
            await provider.renameList(list.id, newName);
          },
        );
      },
    );
  }

  Future<void> _deleteList(TaskList list) async {
    final provider = context.read<ListProvider>();
    final canDelete = await provider.canDelete(list.name);

    if (!mounted) return;

    if (!canDelete) {
      showCannotDeleteListDialog(context: context);
      return;
    }

    await showDeleteListDialog(
      context: context,
      listName: list.name,
      onConfirm: () async {
        await provider.deleteList(list.id);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit Lists"),
        centerTitle: true,
        elevation: 0,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showCreateSheet,
        child: const Icon(Icons.add, color: Colors.white),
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
        child: SafeArea(
          child: Consumer2<ListProvider, TaskProvider>(
            builder: (context, listProvider, taskProvider, child) {
              final lists = listProvider.lists;

              return ListView.builder(
                physics: const BouncingScrollPhysics(), 
                padding: const EdgeInsets.only(top: 12, bottom: 90),
                itemCount: lists.length,
                itemBuilder: (context, index) {
                  final list = lists[index];
                  
                  final isSystemList = list.id <= 0;

                  return ListTileCard(
                    taskList: list,
                    isSelected: list.id == listProvider.selectedListId,
                    taskCount: taskProvider.taskCount(list.name),
                    canRename: !isSystemList,
                    canDelete: !isSystemList,
                    onTap: () {
                      listProvider.selectList(list.id);
                      taskProvider.selectList(list.name);
                    },
                    onEdit: () => _renameList(list),
                    onDelete: () => _deleteList(list),
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}