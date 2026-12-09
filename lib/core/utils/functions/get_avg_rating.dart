import 'package:fruits_app/core/models/review_model.dart';

/// Average of the reviews' ratings, or 0 when there are no reviews
/// (dividing by zero used to give NaN).
num getAvgReviewsRating(List<ReviewModel> reviews) {
  if (reviews.isEmpty) return 0;
  num sum = 0;
  for (var review in reviews) {
    sum += review.rating;
  }
  final avg = sum / reviews.length;
  return avg.isFinite ? avg : 0;
}
