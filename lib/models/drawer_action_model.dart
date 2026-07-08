import 'package:flutter/material.dart';

class DrawerActionModel {
  final String id;
  final String title;
  final IconData icon;
  final VoidCallback onTap;

  const DrawerActionModel({
    required this.id,
    required this.title,
    required this.icon,
    required this.onTap,
  });
}