import 'package:flutter/material.dart';

class AddTaskAppBar extends StatelessWidget implements PreferredSizeWidget {
  const AddTaskAppBar({
    super.key,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 0,
      scrolledUnderElevation: 0,
      automaticallyImplyLeading: false,

      leading: IconButton(
        tooltip: "Back",
        splashRadius: 24,
        icon: const Icon(
          Icons.arrow_back_ios_new_rounded,
          size: 22, 
        ),
        onPressed: () => Navigator.of(context).pop(),
      ),

      titleSpacing: 0,

      title: const Text(
        "New Task",
        style: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w700,
          letterSpacing: .2,
        ),
      ),

      centerTitle: false,
    );
  }
}