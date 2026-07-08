import 'package:flutter/material.dart';

class DrawerItemModel {
  final String id;

  /// يظهر للمستخدم
  final String title;

  /// أيقونة العنصر
  final IconData icon;

  /// عدد المهام داخل القائمة
  final int taskCount;

  /// هل العنصر محدد حاليا؟
  final bool isSelected;

  /// هل يسمح بإظهار Badge؟
  final bool showBadge;

  const DrawerItemModel({
    required this.id,
    required this.title,
    required this.icon,
    this.taskCount = 0,
    this.isSelected = false,
    this.showBadge = true,
  });

  DrawerItemModel copyWith({
    String? id,
    String? title,
    IconData? icon,
    int? taskCount,
    bool? isSelected,
    bool? showBadge,
  }) {
    return DrawerItemModel(
      id: id ?? this.id,
      title: title ?? this.title,
      icon: icon ?? this.icon,
      taskCount: taskCount ?? this.taskCount,
      isSelected: isSelected ?? this.isSelected,
      showBadge: showBadge ?? this.showBadge,
    );
  }
}