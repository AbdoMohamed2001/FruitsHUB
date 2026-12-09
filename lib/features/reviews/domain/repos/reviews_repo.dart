import 'package:dartz/dartz.dart';

import '../../../../core/errors/failure.dart';
import '../entities/product_review_entity.dart';

abstract class ReviewsRepo {
  /// A product's reviews, newest first. Updates live.
  Stream<List<ProductReviewEntity>> watchReviews(String productId);

  /// Adds the signed-in user's review, or replaces it if they already
  /// reviewed this product. Also updates the product's average rating.
  Future<Either<Failure, void>> saveReview({
    required String productId,
    required int rating,
    required String comment,
  });

  /// Id of the signed-in user (to find "your review").
  String get currentUserId;
}
