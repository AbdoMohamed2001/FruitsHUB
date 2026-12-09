import 'package:equatable/equatable.dart';
import 'package:fruits_app/core/entities/localized_text.dart';
import 'package:fruits_app/core/entities/review_entity.dart';

class ProductEntity extends Equatable {
  // Localized fields ({en, ar, my} in Firestore).
  final LocalizedText localizedName;
  final LocalizedText localizedDescription;

  final num price;
  final String code;
  final String category;
  final String docId;
  final bool isFeatured;
  String? imageUrl;
  final num expMonths;
  final bool inOffer;
  final num noOfCalories;
  final num noOfGrams;
  final num avgRating;
  final num ratingCount;
  final List<ReviewEntity> reviews;

  // New schema fields.
  final String productId;
  final List<String> colors;
  final String createdAt;
  final num discount;
  final num discountedPrice;
  final String gender;
  final List<String> images;
  final bool inSale;
  final bool inStock;
  final List<num> ratings;
  final num salesCount;
  final List<String> sizes;

  /// First variant image for each colour name (from Firestore `variants`).
  final Map<String, String> colorImages;

  ProductEntity({
    required this.localizedName,
    required this.price,
    required this.code,
    required this.localizedDescription,
    required this.category,
    required this.isFeatured,
    required this.docId,
    this.imageUrl,
    required this.expMonths,
    required this.inOffer,
    required this.noOfCalories,
    required this.noOfGrams,
    required this.avgRating,
    required this.ratingCount,
    required this.reviews,
    this.productId = '',
    this.colors = const [],
    this.createdAt = '',
    this.discount = 0,
    this.discountedPrice = 0,
    this.gender = '',
    this.images = const [],
    this.inSale = false,
    this.inStock = true,
    this.ratings = const [],
    this.salesCount = 0,
    this.sizes = const [],
    this.colorImages = const {},
  });

  /// Name in the app's current language.
  String get name => localizedName.resolve();

  /// Description in the app's current language.
  String get description => localizedDescription.resolve();

  /// Stable unique id for this product (used e.g. by the cart).
  String get uniqueId =>
      productId.isNotEmpty ? productId : (docId.isNotEmpty ? docId : code);

  /// True when the product is on sale with a lower discounted price.
  bool get hasDiscount =>
      discount > 0 && discountedPrice > 0 && discountedPrice < price;

  /// The price the customer actually pays.
  num get effectivePrice => hasDiscount ? discountedPrice : price;

  @override
  List<Object?> get props => [code, productId, docId];
}
