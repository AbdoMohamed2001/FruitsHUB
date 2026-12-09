import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/constants.dart';
import '../../../../core/utils/widgets/custom_button.dart';
import '../../../../core/utils/widgets/empty_state_view.dart';
import '../../../../generated/l10n.dart';
import '../cubits/product_reviews_cubit/product_reviews_cubit.dart';
import '../functions/open_write_review.dart';
import 'review_card.dart';
import 'reviews_summary_card.dart';

/// Summary card + list of reviews (yours first), and the write/edit button
/// pinned at the bottom.
class ReviewsViewBody extends StatelessWidget {
  const ReviewsViewBody({super.key, required this.productId});

  final String productId;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductReviewsCubit, ProductReviewsState>(
      builder: (context, state) {
        final myReview = state is ProductReviewsSuccess ? state.myReview : null;
        return Column(
          children: [
            Expanded(
              child: switch (state) {
                ProductReviewsLoading() =>
                  const Center(child: CircularProgressIndicator()),
                ProductReviewsFailure(:final message) => EmptyStateView(
                    icon: Icons.error_outline_rounded,
                    title: message,
                  ),
                ProductReviewsSuccess(:final reviews, :final summary) =>
                  reviews.isEmpty
                      ? EmptyStateView(
                          icon: Icons.rate_review_outlined,
                          title: S.of(context).noReviewsYet,
                          subtitle: S.of(context).beFirstToReview,
                        )
                      : ListView(
                          padding: const EdgeInsets.fromLTRB(
                              kHorizontalPadding, 12, kHorizontalPadding, 16),
                          children: [
                            ReviewsSummaryCard(summary: summary),
                            const SizedBox(height: 16),
                            if (myReview != null) ...[
                              ReviewCard(review: myReview, isMine: true),
                              const SizedBox(height: 10),
                            ],
                            for (final review in reviews)
                              if (review.userId != myReview?.userId) ...[
                                ReviewCard(review: review),
                                const SizedBox(height: 10),
                              ],
                          ],
                        ),
              },
            ),
            SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                    kHorizontalPadding, 8, kHorizontalPadding, 12),
                child: CustomButton(
                  text: myReview == null
                      ? S.of(context).writeReview
                      : S.of(context).editReview,
                  icon: Icons.rate_review_outlined,
                  onPressed: () => openWriteReview(
                    context,
                    productId: productId,
                    existing: myReview,
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
