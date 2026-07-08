import 'package:flutter/material.dart';
import '../models/drawer_item_model.dart';

class DrawerProvider extends ChangeNotifier {

  final List<DrawerItemModel> _items = [

    DrawerItemModel(
      id: "all",
      title: "All Lists",
      icon: Icons.home_outlined,
      taskCount: 1,
      isSelected: true,
    ),

    DrawerItemModel(
      id: "default",
      title: "Default",
      icon: Icons.view_list_outlined,
      taskCount: 1,
    ),

    DrawerItemModel(
      id: "personal",
      title: "Personal",
      icon: Icons.view_list_outlined,
    ),

    DrawerItemModel(
      id: "shopping",
      title: "Shopping",
      icon: Icons.view_list_outlined,
    ),

    DrawerItemModel(
      id: "wishlist",
      title: "Wishlist",
      icon: Icons.view_list_outlined,
    ),

    DrawerItemModel(
      id: "work",
      title: "Work",
      icon: Icons.view_list_outlined,
    ),

    DrawerItemModel(
      id: "finished",
      title: "Finished",
      icon: Icons.playlist_add_check_circle_outlined,
      showBadge: false,
    ),
  ];

  List<DrawerItemModel> get items =>
      List.unmodifiable(_items);

  DrawerItemModel? get selectedItem {

    try {

      return _items.firstWhere(
        (item) => item.isSelected,
      );

    } catch (_) {

      return null;

    }

  }

  void selectItem(String id) {

    for (int i = 0; i < _items.length; i++) {

      _items[i] = _items[i].copyWith(
        isSelected: _items[i].id == id,
      );

    }

    notifyListeners();
  }

  void updateTaskCount(
    String id,
    int count,
  ) {

    final index =
        _items.indexWhere((e) => e.id == id);

    if (index == -1) return;

    _items[index] = _items[index].copyWith(
      taskCount: count,
    );

    notifyListeners();
  }

}