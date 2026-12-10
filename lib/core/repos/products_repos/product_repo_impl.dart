import 'dart:developer';
import 'package:dartz/dartz.dart';
import 'package:fruits_app/core/entities/product_entity.dart';
import 'package:fruits_app/core/errors/failure.dart';
import 'package:fruits_app/core/models/product_model.dart';
import 'package:fruits_app/core/repos/products_repos/product_repo.dart';
import 'package:fruits_app/core/services/database_services.dart';
import 'package:fruits_app/core/utils/backend_endpoints.dart';
import 'package:fruits_app/core/utils/functions/getCachedUserData.dart';
import 'package:fruits_app/features/home/data/models/fav_product_model.dart';
import 'package:fruits_app/generated/l10n.dart';

class ProductRepoImpl implements ProductRepo {
  final DatabaseServices databaseServices;

  ProductRepoImpl({required this.databaseServices});

  // ---------------------------------------------------------------------
  // In-memory cache
  //
  // Product lists are cached for [_cacheTtl] and concurrent calls share one
  // request, so data prefetched on the splash screen is shown instantly on
  // the home screen, and search can filter all products without refetching.
  // Failures are never cached.
  // ---------------------------------------------------------------------
  static const _cacheTtl = Duration(minutes: 5);
  final _cache = <String, _CacheEntry>{};

  Future<Either<Failure, List<ProductEntity>>> _cached(
    String key,
    Future<Either<Failure, List<ProductEntity>>> Function() load,
  ) {
    final entry = _cache[key];
    if (entry != null && !entry.isExpired) return entry.future;
    final future = load();
    _cache[key] = _CacheEntry(future, DateTime.now().add(_cacheTtl));
    // Drop failed results so the next call retries.
    future.then((result) {
      if (result.isLeft() && identical(_cache[key]?.future, future)) {
        _cache.remove(key);
      }
    });
    return future;
  }

  @override
  void clearCache() => _cache.clear();

  @override
  Future<void> prefetchHome() async {
    await Future.wait([
      getBestSellingProducts(),
      getOfferProducts(),
      getLatestProducts(),
    ]);
  }

  @override
  Future<Either<Failure, List<ProductEntity>>> getProductsPage({
    String? startAfterId,
    int limit = 10,
  }) async {
    try {
      final data = await databaseServices.getData(
        path: BackEndEndPoints.productsCollection,
        query: {
          'orderBy': 'productId',
          'limit': limit,
          if (startAfterId != null) 'startAfter': [startAfterId],
        },
      ) as List<Map<String, dynamic>>;
      return right(
          data.map((e) => ProductModel.fromJson(e).toEntity()).toList());
    } catch (e) {
      log('there is error in getProductsPage in products repo impl $e');
      return left(ServerFailure(message: S.current.somethingWentWrong));
    }
  }

  @override
  Future<Either<Failure, List<ProductEntity>>> getBestSellingProducts() =>
      _cached('bestSelling', _fetchBestSelling);

  Future<Either<Failure, List<ProductEntity>>> _fetchBestSelling() async {
    try {
      var data = await databaseServices.getData(
        path: BackEndEndPoints.productsCollection,
        query: {
          'limit': 30,
          'orderBy': 'salesCount',
          'descending': true,
        },
      ) as List<Map<String, dynamic>>;
      // Top sellers that have sold at least once and have a photo
      // (products without images would show as empty cards).
      final products = data
          .map((e) => ProductModel.fromJson(e).toEntity())
          .where((p) =>
              p.salesCount > 0 && (p.imageUrl?.trim().isNotEmpty ?? false))
          .take(10)
          .toList();
      return right(products);
    } catch (e) {
      log('there is error in getBestSellingProducts in products repo impl $e');
      return left(ServerFailure(message: 'There is error while getting data!'));
    }
  }

  /// Products with the biggest discount (on sale), for the home offer cards.
  /// Ordered by a single field only, so no composite index is needed.
  @override
  Future<Either<Failure, List<ProductEntity>>> getOfferProducts({
    int limit = 5,
  }) =>
      _cached('offers_$limit', () => _fetchOffers(limit));

  Future<Either<Failure, List<ProductEntity>>> _fetchOffers(int limit) async {
    try {
      var data = await databaseServices.getData(
        path: BackEndEndPoints.productsCollection,
        query: {
          'orderBy': 'discount',
          'descending': true,
          'limit': limit,
        },
      ) as List<Map<String, dynamic>>;
      final products = data
          .map((e) => ProductModel.fromJson(e).toEntity())
          .where((p) => p.discount > 0 && p.imageUrl != null)
          .toList();
      return right(products);
    } catch (e) {
      log('there is error in getOfferProducts in products repo impl $e');
      return left(ServerFailure(message: 'There is error while getting data!'));
    }
  }

  /// Newest products first (by `createdAt`), for the "Our products" list.
  @override
  Future<Either<Failure, List<ProductEntity>>> getLatestProducts({
    int limit = 15,
  }) =>
      _cached('latest_$limit', () => _fetchLatest(limit));

  Future<Either<Failure, List<ProductEntity>>> _fetchLatest(int limit) async {
    try {
      var data = await databaseServices.getData(
        path: BackEndEndPoints.productsCollection,
        query: {
          'orderBy': 'createdAt',
          'descending': true,
          'limit': limit,
        },
      ) as List<Map<String, dynamic>>;
      final products =
          data.map((e) => ProductModel.fromJson(e).toEntity()).toList();
      return right(products);
    } catch (e) {
      log('there is error in getLatestProducts in products repo impl $e');
      return left(ServerFailure(message: S.current.somethingWentWrong));
    }
  }

  /// All products whose `category` field equals [category], best sellers
  /// first. Sorted in the app so Firestore doesn't need a composite index.
  @override
  Future<Either<Failure, List<ProductEntity>>> getProductsByCategory({
    required String category,
  }) =>
      _cached('category_$category', () => _fetchByCategory(category));

  Future<Either<Failure, List<ProductEntity>>> _fetchByCategory(
      String category) async {
    try {
      var data = await databaseServices.getData(
        path: BackEndEndPoints.productsCollection,
        query: {'whereField': 'category', 'isEqualTo': category},
      ) as List<Map<String, dynamic>>;
      final products = data
          .map((e) => ProductModel.fromJson(e).toEntity())
          .toList()
        ..sort((a, b) => b.salesCount.compareTo(a.salesCount));
      return right(products);
    } catch (e) {
      log('there is error in getProductsByCategory in products repo impl $e');
      return left(ServerFailure(message: S.current.somethingWentWrong));
    }
  }

  @override
  Future<Either<Failure, List<ProductEntity>>> getFeaturedProducts() async {
    try {
      var data = await databaseServices.getData(
        path: BackEndEndPoints.productsCollection,
        query: {
          'where': 'isFeatured',
          'orderBy': 'salesCount',
        },
      ) as List<Map<String, dynamic>>;
      List<ProductModel> productsModels =
          data.map((e) => ProductModel.fromJson(e)).toList();
      List<ProductEntity> products =
          productsModels.map((model) => model.toEntity()).toList();
      return right(products);
    } catch (e) {
      log('there is error in getBestSellingProducts in products repo impl $e');
      return left(ServerFailure(message: 'There is error while getting data!'));
    }
  }

  @override
  Future<Either<Failure, List<ProductEntity>>> getProducts() =>
      _cached('all', _fetchAll);

  Future<Either<Failure, List<ProductEntity>>> _fetchAll() async {
    try {
      var data = await databaseServices.getData(
              path: BackEndEndPoints.productsCollection)
          as List<Map<String, dynamic>>;
      List<ProductModel> productsModels =
          data.map((e) => ProductModel.fromJson(e)).toList();
      List<ProductEntity> products =
          productsModels.map((model) => model.toEntity()).toList();
      return right(products);
    } catch (e) {
      log('there is error in getProducts in products repo impl $e');
      return left(ServerFailure(message: 'There is error while getting data!'));
    }
  }

  @override
  Future<Either<Failure, ProductEntity>> getProduct({
    required String recordId,
  }) async {
    try {
      var data = await databaseServices.getData(
        path: BackEndEndPoints.productsCollection,
        recordId: recordId,
      ) as Map<String, dynamic>;
      ProductModel productModel = ProductModel.fromJson(data);
      ProductEntity product = productModel.toEntity();
      return right(product);
    } catch (e) {
      log('there is error in getProduct in products repo impl $e');
      return left(ServerFailure(message: 'There is error while getting data!'));
    }
  }

  @override
  Future<Either<Failure, List<ProductEntity>>>
      getUserFavouriteProducts() async {
    try {
      var data = await databaseServices.getData(
        path: BackEndEndPoints.userCollection,
        subPath: BackEndEndPoints.userFavouriteCollection,
        subRecordId: getCachedUserData().id,
      ) as List<Map<String, dynamic>>;
      //get favourite product model
      List<FavouriteProductModel> favouriteProductModels =
          data.map((e) => FavouriteProductModel.fromJson(e)).toList();
      //convert to product entity
      List<ProductEntity> products =
          await FavouriteProductModel.toProductEntityList(
              favouriteProductModels);
      return right(products);
    } catch (e) {
      log('there is error in getFavouriteData in products repo impl $e');
      return left(ServerFailure(message: S.current.somethingWentWrong));
    }
  }

  @override
  Future<Either<Failure, List<String>>> getUserFavouriteIds() async {
    try {
      final data = await databaseServices.getData(
        path: BackEndEndPoints.userCollection,
        subPath: BackEndEndPoints.userFavouriteCollection,
        subRecordId: getCachedUserData().id,
      ) as List<Map<String, dynamic>>;
      return right(data
          .map((e) => e['docId']?.toString() ?? '')
          .where((id) => id.isNotEmpty)
          .toList());
    } catch (e) {
      log('there is error in getUserFavouriteIds in products repo impl $e');
      return left(ServerFailure(message: S.current.somethingWentWrong));
    }
  }

  @override
  Future<Either<Failure, void>> addProductToFavourite({
    required FavouriteProductModel favProductModel,
  }) async {
    try {
      await databaseServices.addData(
        path: BackEndEndPoints.userCollection,
        recordId: getCachedUserData().id,
        subPath: BackEndEndPoints.userFavouriteCollection,
        subRecordId: favProductModel.docId,
        data: favProductModel.toJson(),
      );
      return right(null);
    } on Exception catch (e) {
      log('there is error in addProductToFavourite in products repo impl $e');
      return left(ServerFailure(message: 'There is error while adding data!'));
    }
  }

  @override
  Future<Either<Failure, void>> removeProductFromFavourite({
    required String productId,
  }) async {
    try {
      await databaseServices.removeData(
        path: BackEndEndPoints.userCollection,
        recordId: getCachedUserData().id,
        subPath: BackEndEndPoints.userFavouriteCollection,
        subRecordId: productId,
      );
      return right(null);
    } on Exception catch (e) {
      log('there is error in removeProductFromFavourite in products repo impl $e');
      return left(
          ServerFailure(message: 'There is error while removing data!'));
    }
  }
}

class _CacheEntry {
  final Future<Either<Failure, List<ProductEntity>>> future;
  final DateTime expiresAt;

  _CacheEntry(this.future, this.expiresAt);

  bool get isExpired => DateTime.now().isAfter(expiresAt);
}
