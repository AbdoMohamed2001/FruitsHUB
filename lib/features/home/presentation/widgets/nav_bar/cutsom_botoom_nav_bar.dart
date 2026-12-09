import 'package:flutter/material.dart';

import '../../../../../core/utils/app_theme.dart';
import '../../../domain/entities/bottom_nav_bar_entity.dart';
import 'nav_bar_item.dart';

/// Floating, rounded bottom navigation bar. The selected tab is owned by the
/// parent (MainView), so other widgets can switch tabs too.
class CustomBottomNavBar extends StatelessWidget {
  const CustomBottomNavBar({
    super.key,
    required this.selectedIndex,
    required this.onTapped,
  });

  final int selectedIndex;
  final ValueChanged<int> onTapped;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return SafeArea(
      top: false,
      child: Container(
        height: 64,
        margin: const EdgeInsets.fromLTRB(16, 4, 16, 12),
        padding: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(32),
          border: Border.all(color: colors.outlineVariant, width: 1.5),
          boxShadow: [
            BoxShadow(
              color:
                  Colors.black.withValues(alpha: context.isDark ? 0.4 : 0.08),
              blurRadius: 20,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: bottomNavBarList.map((e) {
            return GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => onTapped(e.index),
              child: NavBarItem(
                isSelected: selectedIndex == e.index,
                bottomNavBarEntity: e,
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
