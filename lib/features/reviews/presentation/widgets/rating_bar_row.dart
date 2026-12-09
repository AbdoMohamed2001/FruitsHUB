import 'package:flutter/material.dart';

import '../../../../core/utils/app_theme.dart';
import '../../../../core/utils/text_styles.dart';
import 'review_stars.dart';

/// "5 ★ ▬▬▬▬▬▬░░ 12" — one line of the rating breakdown.
class RatingBarRow extends StatelessWidget {
  const RatingBarRow({
    super.key,
    required this.star,
    required this.percent,
    required this.count,
  });

  final int star;
  final double percent;
  final int count;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          SizedBox(
            width: 12,
            child: Text('$star', style: TextStyles.textStyle13SemiBold),
          ),
          const Icon(Icons.star_rounded,
              size: 14, color: ReviewStars.starColor),
          const SizedBox(width: 8),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: percent,
                minHeight: 7,
                backgroundColor: colors.surfaceContainerHighest,
                valueColor: const AlwaysStoppedAnimation(ReviewStars.starColor),
              ),
            ),
          ),
          const SizedBox(width: 8),
          SizedBox(
            width: 24,
            child: Text(
              '$count',
              textAlign: TextAlign.end,
              style: TextStyles.textStyle13Regular
                  .copyWith(color: colors.onSurfaceVariant),
            ),
          ),
        ],
      ),
    );
  }
}
