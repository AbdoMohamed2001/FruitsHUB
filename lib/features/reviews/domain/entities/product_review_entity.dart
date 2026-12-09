/// One user's review of a product. Each user has at most one review per
/// product (stored under their user id), so posting again edits it.
class ProductReviewEntity {
  final String userId;
  final String userName;
  final int rating; // 1–5
  final String comment;
  final DateTime createdAt;

  const ProductReviewEntity({
    required this.userId,
    required this.userName,
    required this.rating,
    required this.comment,
    required this.createdAt,
  });
}
