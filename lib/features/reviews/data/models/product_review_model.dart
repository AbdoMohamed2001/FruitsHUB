import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/product_review_entity.dart';

class ProductReviewModel {
  final String userId;
  final String userName;
  final int rating;
  final String comment;
  final DateTime createdAt;

  ProductReviewModel({
    required this.userId,
    required this.userName,
    required this.rating,
    required this.comment,
    required this.createdAt,
  });

  factory ProductReviewModel.fromJson(Map<String, dynamic> json) {
    final created = json['createdAt'];
    return ProductReviewModel(
      userId: json['userId']?.toString() ?? '',
      userName: json['userName']?.toString() ?? '',
      rating: (json['rating'] as num?)?.toInt() ?? 0,
      comment: json['comment']?.toString() ?? '',
      // Null while the server timestamp of a just-written review is pending.
      createdAt: created is Timestamp ? created.toDate() : DateTime.now(),
    );
  }

  /// [createdAt] is set by the server so all devices agree on the time.
  Map<String, dynamic> toJson() => {
        'userId': userId,
        'userName': userName,
        'rating': rating,
        'comment': comment,
        'createdAt': FieldValue.serverTimestamp(),
      };

  ProductReviewEntity toEntity() => ProductReviewEntity(
        userId: userId,
        userName: userName,
        rating: rating,
        comment: comment,
        createdAt: createdAt,
      );
}
