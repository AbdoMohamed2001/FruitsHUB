import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fruits_app/core/utils/backend_endpoints.dart';
import 'package:fruits_app/core/utils/functions/getCachedUserData.dart';

import '../../entities/product_entity.dart';
import '../../repos/products_repos/product_repo.dart';
import '../../services/get_it_services_locator.dart';

/// The user's favourite products, updating live when favourites change.
///
/// Favourite ids come from `users/{uid}/favouriteProducts`; the products are
/// taken from the repository's cached product list, so there's no
/// Firestore `whereIn` limit (max 10 ids) and no extra queries.
Stream<List<ProductEntity>> streamUserFavourites() {
  return FirebaseFirestore.instance
      .collection(BackEndEndPoints.userCollection)
      .doc(getCachedUserData().id)
      .collection(BackEndEndPoints.userFavouriteCollection)
      .snapshots()
      .asyncMap((snapshot) async {
    final favIds = snapshot.docs.map((doc) => doc.id).toSet();
    if (favIds.isEmpty) return <ProductEntity>[];

    final result = await getIt<ProductRepo>().getProducts();
    return result.fold(
      (failure) => throw Exception(failure.message),
      (products) => products
          .where((p) => favIds.contains(p.docId) || favIds.contains(p.uniqueId))
          .toList(),
    );
  });
}
