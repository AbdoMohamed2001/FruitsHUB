import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/utils/app_theme.dart';

/// Search illustration: a document with text lines and a magnifier.
/// [showCross] puts a ✕ in the lens (no results); without it the lens is
/// empty (start searching). Drawn with widgets so it follows the theme.
class SearchIllustration extends StatelessWidget {
  const SearchIllustration({super.key, this.showCross = false});

  final bool showCross;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final accent = colors.primary;
    final lens = AppColors.violetLight;
    final line = colors.outline.withValues(alpha: 0.7);

    return SizedBox(
      width: 260,
      height: 210,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Soft background circle
          Positioned(
            left: 30,
            top: 0,
            child: Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: colors.surfaceContainerHighest,
              ),
            ),
          ),
          // Document card with text lines
          Positioned(
            left: 78,
            top: 30,
            child: Container(
              width: 104,
              height: 136,
              padding: const EdgeInsets.fromLTRB(12, 18, 12, 12),
              decoration: BoxDecoration(
                color: colors.surface,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _Line(width: 46, color: accent),
                  for (final w in const [70.0, 60.0, 74.0, 56.0]) ...[
                    const SizedBox(height: 12),
                    _Line(width: w, color: line),
                  ],
                ],
              ),
            ),
          ),
          // Small chip at the top end
          Positioned(
            right: 22,
            top: 14,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 7),
              decoration: BoxDecoration(
                color: colors.surface,
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                  ),
                ],
              ),
              child: Row(
                children: [
                  _Dot(size: 7, color: lens),
                  const SizedBox(width: 5),
                  _Line(width: 22, color: lens),
                ],
              ),
            ),
          ),
          // Magnifier: lens + handle
          Positioned(
            left: 128,
            top: 76,
            child: Transform.rotate(
              angle: -math.pi / 4,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 78,
                    height: 78,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: colors.surface.withValues(alpha: 0.75),
                      border: Border.all(color: lens, width: 9),
                    ),
                    child: showCross
                        ? Transform.rotate(
                            angle: math.pi / 4,
                            child: Icon(Icons.close_rounded,
                                size: 46, color: accent),
                          )
                        : null,
                  ),
                  Container(
                    width: 13,
                    height: 34,
                    decoration: BoxDecoration(
                      color: lens,
                      borderRadius: const BorderRadius.vertical(
                          bottom: Radius.circular(8)),
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Decorations
          Positioned(
            left: 40,
            bottom: 26,
            child: Icon(Icons.auto_awesome, size: 20, color: accent),
          ),
          Positioned(right: 18, top: 116, child: _Dot(size: 9, color: accent)),
          Positioned(
            left: 2,
            top: 36,
            child: Transform.rotate(
              angle: -0.5,
              child: _Line(width: 60, color: accent, thickness: 1.6),
            ),
          ),
        ],
      ),
    );
  }
}

class _Line extends StatelessWidget {
  const _Line({required this.width, required this.color, this.thickness = 7});

  final double width;
  final Color color;
  final double thickness;

  @override
  Widget build(BuildContext context) => Container(
        width: width,
        height: thickness,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(thickness),
        ),
      );
}

class _Dot extends StatelessWidget {
  const _Dot({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(shape: BoxShape.circle, color: color),
      );
}
