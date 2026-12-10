import 'package:dartz/dartz.dart';
import '../../../features/home/data/models/fav_product_model.dart';
import '../../entities/product_entity.dart';
import '../../errors/failure.dart';

abstract class ProductRepo {
  /// Loads the home screen's product lists into the cache (used on the
  /// splash screen so home opens instantly).
  Future<void> prefetchHome();

  /// Forgets cached product lists (e.g. for pull-to-refresh).
  void clearCache();

  //GET
  Future<Either<Failure, List<ProductEntity>>> getProducts();
  Future<Either<Failure, ProductEntity>> getProduct({
    required String recordId,
  });
  Future<Either<Failure, List<ProductEntity>>> getBestSellingProducts();
  Future<Either<Failure, List<ProductEntity>>> getFeaturedProducts();
  Future<Either<Failure, List<ProductEntity>>> getOfferProducts({
    int limit = 5,
  });
  Future<Either<Failure, List<ProductEntity>>> getLatestProducts({
    int limit = 15,
  });
  Future<Either<Failure, List<ProductEntity>>> getProductsByCategory({
    required String category,
  });
  Future<Either<Failure, List<ProductEntity>>> getUserFavouriteProducts();

  /// Ids of the signed-in user's favourite products (one small read; used
  /// to rebuild the on-device favourites after login or reinstall).
  Future<Either<Failure, List<String>>> getUserFavouriteIds();

  /// One page of all products, ordered by `productId`. Pass the last
  /// product's id as [startAfterId] to get the next page.
  Future<Either<Failure, List<ProductEntity>>> getProductsPage({
    String? startAfterId,
    int limit = 10,
  });

  //ADD
  Future<Either<Failure, void>> addProductToFavourite({
    required FavouriteProductModel favProductModel,
  });

  Future<Either<Failure, void>> removeProductFromFavourite({
    required String productId,
  });
}
