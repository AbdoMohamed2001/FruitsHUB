import 'package:flutter/material.dart';

import '../app_theme.dart';

/// Round back button used in app bars. Follows the theme, and the arrow
/// points the right way in both Arabic (RTL) and English/Malay (LTR).
class ArrowBackWidget extends StatelessWidget {
  const ArrowBackWidget({super.key, this.onTap});

  /// Defaults to closing the current screen.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Center(
      child: Material(
        color: colors.surface,
        shape: CircleBorder(
          side: BorderSide(color: colors.outlineVariant, width: 1.5),
        ),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap ?? () => Navigator.maybePop(context),
          child: SizedBox(
            width: 42,
            height: 42,
            child: Icon(
              Icons.arrow_back_ios_new_rounded,
              size: 18,
              color: colors.onSurface,
            ),
          ),
        ),
      ),
    );
  }
}
