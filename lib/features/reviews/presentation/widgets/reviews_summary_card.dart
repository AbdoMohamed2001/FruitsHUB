import 'package:flutter/material.dart';

import '../../../../core/utils/app_theme.dart';
import '../../../../core/utils/text_styles.dart';
import '../../../../generated/l10n.dart';
import '../../domain/entities/reviews_summary.dart';
import 'rating_bar_row.dart';
import 'review_stars.dart';

/// Big average + stars + review count, next to the 5→1 star breakdown.
class ReviewsSummaryCard extends StatelessWidget {
  const ReviewsSummaryCard({super.key, required this.summary});

  final ReviewsSummary summary;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Row(
        children: [
          Column(
            children: [
              Text(
                summary.average.toStringAsFixed(1),
                style: TextStyles.textStyle23Bold.copyWith(fontSize: 40),
              ),
              ReviewStars(rating: summary.average),
              const SizedBox(height: 6),
              Text(
                S.of(context).reviewsCount(summary.count),
                style: TextStyles.textStyle13Regular
                    .copyWith(color: colors.onSurfaceVariant),
              ),
            ],
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              children: [
                for (var star = 5; star >= 1; star--)
                  RatingBarRow(
                    star: star,
                    percent: summary.percentOf(star),
                    count: summary.starCounts[star]!,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
