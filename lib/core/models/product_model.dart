import 'package:fruits_app/core/models/review_model.dart';

import '../entities/localized_text.dart';
import '../entities/product_entity.dart';
import '../utils/functions/get_avg_rating.dart';

class ProductModel {
  final LocalizedText name;
  final num price;
  final String code;
  final LocalizedText description;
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
  final List<ReviewModel> reviews;
  final num salesCount;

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
  final List<String> sizes;
  final Map<String, String> colorImages;

  ProductModel({
    this.salesCount = 0,
    required this.name,
    required this.price,
    required this.code,
    required this.description,
    required this.category,
    required this.isFeatured,
    required this.expMonths,
    required this.inOffer,
    required this.noOfCalories,
    required this.noOfGrams,
    required this.avgRating,
    required this.ratingCount,
    required this.reviews,
    required this.docId,
    this.imageUrl,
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
    this.sizes = const [],
    this.colorImages = const {},
  });

  factory ProductModel.fromEntity(ProductEntity productEntity) {
    return ProductModel(
      reviews:
          productEntity.reviews.map((e) => ReviewModel.fromEntity(e)).toList(),
      name: productEntity.localizedName,
      price: productEntity.price,
      code: productEntity.code,
      description: productEntity.localizedDescription,
      category: productEntity.category,
      isFeatured: productEntity.isFeatured,
      imageUrl: productEntity.imageUrl,
      expMonths: productEntity.expMonths,
      inOffer: productEntity.inOffer,
      noOfCalories: productEntity.noOfCalories,
      noOfGrams: productEntity.noOfGrams,
      avgRating: productEntity.avgRating,
      ratingCount: productEntity.ratingCount,
      docId: productEntity.docId,
      salesCount: productEntity.salesCount,
      productId: productEntity.productId,
      colors: productEntity.colors,
      createdAt: productEntity.createdAt,
      discount: productEntity.discount,
      discountedPrice: productEntity.discountedPrice,
      gender: productEntity.gender,
      images: productEntity.images,
      inSale: productEntity.inSale,
      inStock: productEntity.inStock,
      ratings: productEntity.ratings,
      sizes: productEntity.sizes,
      colorImages: productEntity.colorImages,
    );
  }

  /// Reads both the old schema and the new one, so documents that haven't
  /// been migrated yet still load.
  factory ProductModel.fromJson(Map<String, dynamic> json) {
    final productId = json['productId']?.toString() ?? '';
    final images = _stringList(json['images']);
    return ProductModel(
      name: LocalizedText.fromJson(json['name']),
      price: (json['price'] as num?) ?? 0,
      code: json['code']?.toString() ?? productId,
      description: LocalizedText.fromJson(json['description']),
      category: json['category']?.toString() ?? '',
      isFeatured: (json['isFeatured'] as bool?) ?? false,
      docId: json['docId']?.toString() ?? productId,
      imageUrl: json['imageUrl'] as String? ??
          json['thumbnail'] as String? ??
          (images.isNotEmpty ? images.first : null),
      expMonths: (json['expMonths'] as num?) ?? 0,
      inOffer: (json['inOffer'] as bool?) ?? (json['inSale'] as bool?) ?? false,
      noOfCalories: (json['noOfCalories'] as num?) ?? 0,
      noOfGrams: (json['noOfGrams'] as num?) ?? 0,
      avgRating:
          (json['avgRating'] as num?) ?? (json['ratingAverage'] as num?) ?? 0,
      ratingCount: (json['ratingCount'] as num?) ?? 0,
      salesCount: (json['salesCount'] as num?) ?? 0,
      reviews: json['reviews'] is List
          ? List<ReviewModel>.from(
              (json['reviews'] as List).map((e) => ReviewModel.fromJson(e)))
          : [],
      productId: productId,
      colors: _stringList(json['colors']),
      createdAt: json['createdAt']?.toString() ?? '',
      discount: (json['discount'] as num?) ?? 0,
      discountedPrice: (json['discountedPrice'] as num?) ?? 0,
      gender: json['gender']?.toString() ?? '',
      images: images,
      inSale: (json['inSale'] as bool?) ?? false,
      inStock: (json['inStock'] as bool?) ?? true,
      ratings: json['ratings'] is List
          ? (json['ratings'] as List).whereType<num>().toList()
          : [],
      sizes: _stringList(json['sizes']),
      colorImages: _colorImages(json['variants']),
    );
  }

  static List<String> _stringList(dynamic value) =>
      value is List ? value.map((e) => e.toString()).toList() : [];

  /// Maps each variant colour to its first image.
  static Map<String, String> _colorImages(dynamic variants) {
    final result = <String, String>{};
    if (variants is! List) return result;
    for (final v in variants.whereType<Map>()) {
      final color = v['color']?.toString();
      final image = v['image']?.toString();
      if (color == null || color.isEmpty || image == null || image.isEmpty) {
        continue;
      }
      result.putIfAbsent(color, () => image);
    }
    return result;
  }

  ProductEntity toEntity() {
    return ProductEntity(
      localizedName: name,
      price: price,
      code: code,
      localizedDescription: description,
      category: category,
      isFeatured: isFeatured,
      docId: docId,
      imageUrl: imageUrl,
      expMonths: expMonths,
      inOffer: inOffer,
      noOfCalories: noOfCalories,
      noOfGrams: noOfGrams,
      // Use the reviews when there are any, otherwise the stored average.
      avgRating: reviews.isNotEmpty
          ? getAvgReviewsRating(reviews)
          : (avgRating.isFinite ? avgRating : 0),
      ratingCount: ratingCount,
      reviews: reviews.map((e) => e.toEntity()).toList(),
      salesCount: salesCount,
      productId: productId,
      colors: colors,
      createdAt: createdAt,
      discount: discount,
      discountedPrice: discountedPrice,
      gender: gender,
      images: images,
      inSale: inSale,
      inStock: inStock,
      ratings: ratings,
      sizes: sizes,
      colorImages: colorImages,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name.toJson(),
      'price': price,
      'code': code,
      'description': description.toJson(),
      'category': category,
      'isFeatured': isFeatured,
      'docId': docId,
      'imageUrl': imageUrl,
      'expMonths': expMonths,
      'inOffer': inOffer,
      'noOfCalories': noOfCalories,
      'noOfGrams': noOfGrams,
      'avgRating': avgRating,
      'ratingCount': ratingCount,
      'reviews': reviews.map((e) => e.toJson()).toList(),
      'salesCount': salesCount,
      'productId': productId,
      'colors': colors,
      'createdAt': createdAt,
      'discount': discount,
      'discountedPrice': discountedPrice,
      'gender': gender,
      'images': images,
      'inSale': inSale,
      'inStock': inStock,
      'ratings': ratings,
      'sizes': sizes,
    };
  }
}
