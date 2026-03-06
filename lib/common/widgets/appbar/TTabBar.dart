import 'package:babulstore/utils/constants/colors.dart';
import 'package:flutter/material.dart';

class TTabBar extends StatelessWidget implements PreferredSizeWidget {
  const TTabBar({super.key, required this.tabs});

  final List<String> tabs;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final darkMode = Theme.of(context).brightness == Brightness.dark;
    return Material(
      color: darkMode ? TColors.dark : TColors.white,
      child: TabBar(
        isScrollable: true,
        tabAlignment: TabAlignment.start,
        indicatorColor: TColors.primary,
        labelColor: Theme.of(context).textTheme.bodyMedium!.color,
        unselectedLabelColor: Theme.of(context).textTheme.bodyMedium!.color,
        tabs: [for (final tab in tabs) Tab(child: Text(tab))],
      ),
    );
  }
}
