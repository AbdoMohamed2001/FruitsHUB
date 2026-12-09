part of 'product_reviews_cubit.dart';

sealed class ProductReviewsState {}

final class ProductReviewsLoading extends ProductReviewsState {}

final class ProductReviewsSuccess extends ProductReviewsState {
  final List<ProductReviewEntity> reviews;
  final ReviewsSummary summary;

  /// The signed-in user's review, if they wrote one.
  final ProductReviewEntity? myReview;

  ProductReviewsSuccess({
    required this.reviews,
    required this.summary,
    this.myReview,
  });
}

final class ProductReviewsFailure extends ProductReviewsState {
  final String message;
  ProductReviewsFailure(this.message);
}
