import 'package:flutter/material.dart';

import '../../../../core/utils/text_styles.dart';

/// Page indicator for the image carousel: dots for a few photos, or a
/// compact "3 / 24" pill when there are too many dots to fit.
class CarouselPageIndicator extends StatelessWidget {
  const CarouselPageIndicator({
    super.key,
    required this.count,
    required this.current,
  });

  /// More photos than this show the counter instead of dots.
  static const maxDots = 8;

  final int count;
  final int current;

  @override
  Widget build(BuildContext context) {
    if (count > maxDots) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
        decoration: BoxDecoration(
          color: Colors.black.withValues(alpha: 0.55),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          '${current + 1} / $count',
          style: TextStyles.captionStrong.copyWith(color: Colors.white),
        ),
      );
    }
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < count; i++)
          AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            margin: const EdgeInsets.symmetric(horizontal: 3),
            width: i == current ? 18 : 6,
            height: 6,
            decoration: BoxDecoration(
              color: i == current
                  ? Colors.black87
                  : Colors.black.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(3),
            ),
          ),
      ],
    );
  }
}
