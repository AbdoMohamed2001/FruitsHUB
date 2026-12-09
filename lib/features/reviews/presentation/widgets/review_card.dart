import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/utils/app_theme.dart';
import '../../../../core/utils/text_styles.dart';
import '../../../../generated/l10n.dart';
import '../../domain/entities/product_review_entity.dart';
import 'review_stars.dart';
import 'reviewer_avatar.dart';

/// One review: avatar, name, date, stars and comment. The user's own review
/// gets a "Your review" tag.
class ReviewCard extends StatelessWidget {
  const ReviewCard({super.key, required this.review, this.isMine = false});

  final ProductReviewEntity review;
  final bool isMine;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final locale = Localizations.localeOf(context).toLanguageTag();
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isMine ? colors.primary : colors.outlineVariant,
          width: isMine ? 1.5 : 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              ReviewerAvatar(name: review.userName),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      review.userName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyles.textStyle13Bold,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      DateFormat.yMMMd(locale).format(review.createdAt),
                      style: TextStyles.textStyle13Regular
                          .copyWith(color: colors.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
              if (isMine)
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: colors.primary,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    S.of(context).yourReview,
                    style: TextStyles.textStyle13SemiBold
                        .copyWith(color: colors.onPrimary, fontSize: 11),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 10),
          ReviewStars(rating: review.rating.toDouble()),
          if (review.comment.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              review.comment,
              style: TextStyles.textStyle13SemiBold.copyWith(
                color: colors.onSurfaceVariant,
                fontWeight: FontWeight.w500,
                height: 1.5,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
