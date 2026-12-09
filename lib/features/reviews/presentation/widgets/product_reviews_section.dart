import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/app_theme.dart';
import '../../../../core/utils/text_styles.dart';
import '../../../../generated/l10n.dart';
import '../cubits/product_reviews_cubit/product_reviews_cubit.dart';
import '../functions/open_write_review.dart';
import '../views/reviews_view.dart';
import 'review_card.dart';
import 'review_stars.dart';

/// Reviews block on the product details screen: average + count with
/// "See all", the 2 newest reviews, and a write/edit review button.
class ProductReviewsSection extends StatelessWidget {
  const ProductReviewsSection({super.key, required this.productId});

  final String productId;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return BlocBuilder<ProductReviewsCubit, ProductReviewsState>(
      builder: (context, state) {
        if (state is! ProductReviewsSuccess) return const SizedBox.shrink();
        final summary = state.summary;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header: title, stars, average and count
            Row(
              children: [
                Text(S.of(context).reviews, style: TextStyles.textStyle16Bold),
                const Spacer(),
                if (summary.count > 0)
                  TextButton(
                    onPressed: () =>
                        ReviewsView.open(context, productId: productId),
                    child: Text(S.of(context).seeAllReviews,
                        style: TextStyles.textStyle13Bold
                            .copyWith(color: colors.onSurface)),
                  ),
              ],
            ),
            Row(
              children: [
                ReviewStars(rating: summary.average, size: 18),
                const SizedBox(width: 8),
                Text(summary.average.toStringAsFixed(1),
                    style: TextStyles.textStyle13Bold),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    '(${S.of(context).reviewsCount(summary.count)})',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyles.textStyle13Regular
                        .copyWith(color: colors.onSurfaceVariant),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            for (final review in state.reviews.take(2)) ...[
              ReviewCard(
                review: review,
                isMine: review.userId == state.myReview?.userId,
              ),
              const SizedBox(height: 10),
            ],
            OutlinedButton.icon(
              onPressed: () => openWriteReview(
                context,
                productId: productId,
                existing: state.myReview,
              ),
              icon: const Icon(Icons.rate_review_outlined, size: 18),
              label: Text(state.myReview == null
                  ? S.of(context).writeReview
                  : S.of(context).editReview),
              style: OutlinedButton.styleFrom(
                foregroundColor: colors.onSurface,
                minimumSize: const Size(double.infinity, 46),
                shape: const StadiumBorder(),
                side: BorderSide(color: colors.outlineVariant, width: 1.5),
                textStyle: TextStyles.textStyle13Bold,
              ),
            ),
          ],
        );
      },
    );
  }
}
