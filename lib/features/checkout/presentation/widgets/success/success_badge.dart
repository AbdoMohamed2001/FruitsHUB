import 'package:flutter/material.dart';

import '../../../../../core/utils/app_theme.dart';

/// Big check badge that pops in, with a few dots around it.
class SuccessBadge extends StatelessWidget {
  const SuccessBadge({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.4, end: 1),
      duration: const Duration(milliseconds: 600),
      curve: Curves.elasticOut,
      builder: (_, scale, child) => Transform.scale(scale: scale, child: child),
      child: SizedBox(
        width: 150,
        height: 150,
        child: Stack(
          alignment: Alignment.center,
          children: [
            for (final dot in const [
              (Alignment(-0.9, -0.6), 8.0),
              (Alignment(0.8, -0.85), 6.0),
              (Alignment(0.95, 0.4), 9.0),
              (Alignment(-0.7, 0.9), 6.0),
              (Alignment(0.1, -1), 5.0),
            ])
              Align(
                alignment: dot.$1,
                child: Container(
                  width: dot.$2,
                  height: dot.$2,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: colors.primary.withValues(alpha: 0.25),
                  ),
                ),
              ),
            Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: colors.primary,
              ),
              child:
                  Icon(Icons.check_rounded, size: 54, color: colors.onPrimary),
            ),
          ],
        ),
      ),
    );
  }
}
