import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/utils/backend_endpoints.dart';
import '../../../../core/utils/functions/getCachedUserData.dart';
import '../../../../generated/l10n.dart';
import '../../domain/entities/product_review_entity.dart';
import '../../domain/repos/reviews_repo.dart';
import '../models/product_review_model.dart';

/// Reviews live in `products/{productId}/reviews/{userId}`.
class ReviewsRepoImpl implements ReviewsRepo {
  ReviewsRepoImpl({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _firestore;

  DocumentReference<Map<String, dynamic>> _productRef(String productId) =>
      _firestore.collection(BackEndEndPoints.productsCollection).doc(productId);

  CollectionReference<Map<String, dynamic>> _reviewsRef(String productId) =>
      _productRef(productId)
          .collection(BackEndEndPoints.productReviewsCollection);

  @override
  String get currentUserId => getCachedUserData().id;

  @override
  Stream<List<ProductReviewEntity>> watchReviews(String productId) {
    return _reviewsRef(productId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => ProductReviewModel.fromJson(doc.data()).toEntity())
            .toList());
  }

  @override
  Future<Either<Failure, void>> saveReview({
    required String productId,
    required int rating,
    required String comment,
  }) async {
    try {
      final user = getCachedUserData();
      final reviewRef = _reviewsRef(productId).doc(user.id);
      final productRef = _productRef(productId);

      // One transaction so the review and the product's average rating
      // always stay in sync, even if two users post at the same time.
      await _firestore.runTransaction((transaction) async {
        final product = await transaction.get(productRef);
        final existing = await transaction.get(reviewRef);

        final data = product.data() ?? {};
        final oldCount = (data['ratingCount'] as num?)?.toInt() ?? 0;
        final oldAvg = (data['avgRating'] as num?)?.toDouble() ?? 0;
        final oldRating = (existing.data()?['rating'] as num?)?.toInt();

        final newCount = oldRating == null ? oldCount + 1 : oldCount;
        final newTotal = oldAvg * oldCount - (oldRating ?? 0) + rating;
        final newAvg = newCount == 0 ? 0.0 : newTotal / newCount;

        transaction.set(
          reviewRef,
          ProductReviewModel(
            userId: user.id,
            userName: user.name,
            rating: rating,
            comment: comment,
            createdAt: DateTime.now(),
          ).toJson(),
        );
        transaction.update(productRef, {
          'ratingCount': newCount,
          'avgRating': double.parse(newAvg.toStringAsFixed(2)),
        });
      });
      return right(null);
    } catch (e) {
      log('error in saveReview in reviews repo impl $e');
      return left(ServerFailure(message: S.current.somethingWentWrong));
    }
  }
}
