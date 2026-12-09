import 'product_review_entity.dart';

/// Average rating, total count and how many reviews gave each star.
class ReviewsSummary {
  final double average;
  final int count;

  /// starCounts[5] = number of 5-star reviews, etc.
  final Map<int, int> starCounts;

  const ReviewsSummary({
    required this.average,
    required this.count,
    required this.starCounts,
  });

  factory ReviewsSummary.from(List<ProductReviewEntity> reviews) {
    final counts = {for (var star = 1; star <= 5; star++) star: 0};
    var total = 0;
    for (final review in reviews) {
      final star = review.rating.clamp(1, 5);
      counts[star] = counts[star]! + 1;
      total += star;
    }
    return ReviewsSummary(
      average: reviews.isEmpty ? 0 : total / reviews.length,
      count: reviews.length,
      starCounts: counts,
    );
  }

  /// Share of reviews (0–1) that gave [star] stars.
  double percentOf(int star) => count == 0 ? 0 : starCounts[star]! / count;
}
