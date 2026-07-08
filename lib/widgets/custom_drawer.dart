import 'package:flutter/material.dart';

import 'drawer_footer.dart';
import 'drawer_header.dart';
import 'drawer_list.dart';
import 'drawer_section_title.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      elevation: 0,
      width: MediaQuery.of(context).size.width * .82,
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            const DrawerHeaderWidget(),

            Expanded(
              child: ListView(
                physics: const BouncingScrollPhysics(), 
                padding: EdgeInsets.zero,
                children: [
                  const DrawerSectionTitle(
                    title: "Task Lists",
                  ),

                  const DrawerList(), 

                  const SizedBox(height: 32),

                  Divider(
                    indent: 24,
                    endIndent: 24,
                    color: Theme.of(context).dividerColor.withOpacity(0.2), // لون ديناميكي للفاصل
                  ),

                  const DrawerFooter(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}