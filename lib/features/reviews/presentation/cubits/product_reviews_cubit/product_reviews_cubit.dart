import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../generated/l10n.dart';
import '../../../domain/entities/product_review_entity.dart';
import '../../../domain/entities/reviews_summary.dart';
import '../../../domain/repos/reviews_repo.dart';

part 'product_reviews_state.dart';

/// Listens to one product's reviews. Shared by the product details section
/// and the full reviews screen, so both update the moment a review is posted.
class ProductReviewsCubit extends Cubit<ProductReviewsState> {
  ProductReviewsCubit(this.reviewsRepo) : super(ProductReviewsLoading());

  final ReviewsRepo reviewsRepo;
  StreamSubscription<List<ProductReviewEntity>>? _subscription;

  void watchReviews(String productId) {
    emit(ProductReviewsLoading());
    _subscription?.cancel();
    _subscription = reviewsRepo.watchReviews(productId).listen(
      (reviews) {
        final myId = reviewsRepo.currentUserId;
        ProductReviewEntity? mine;
        for (final review in reviews) {
          if (review.userId == myId) mine = review;
        }
        emit(ProductReviewsSuccess(
          reviews: reviews,
          summary: ReviewsSummary.from(reviews),
          myReview: mine,
        ));
      },
      onError: (Object _) =>
          emit(ProductReviewsFailure(S.current.somethingWentWrong)),
    );
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
