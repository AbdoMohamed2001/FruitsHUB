import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:fruits_app/core/entities/product_entity.dart';
import 'package:fruits_app/core/repos/products_repos/product_repo.dart';
import 'package:meta/meta.dart';

import '../../../features/home/data/models/fav_product_model.dart';
import '../../services/shared_prefs_services.dart';
import '../../utils/constants.dart';

part 'products_state.dart';

class ProductsCubit extends Cubit<ProductsState> {
  ProductsCubit(this.productRepo) : super(ProductsInitial());

  final ProductRepo productRepo;
  List<String> cachedFavouriteProducts = [];
  List<ProductEntity> allProducts = [];
  List<ProductEntity> bestSellingProducts = [];
  List<ProductEntity> featuredProducts = [];

  // ── Favourites ──────────────────────────────────────────────────
  // Firestore (`users/{uid}/favouriteProducts`) is the source of truth.
  // A per-user copy of the ids in Prefs makes hearts show instantly with no
  // reads; it's rebuilt from Firestore once per login (syncFavourites).

  /// Prefs key for the signed-in user's favourite ids.
  String get _favKey =>
      '${kFavProductIds}_${FirebaseAuth.instance.currentUser?.uid ?? 'guest'}';

  /// Shows the saved hearts for the signed-in user immediately.
  void loadCachedFavourites() {
    var ids = Prefs.getStringList(_favKey);
    // Move the old list (one key shared by every account) to this user once.
    final legacy = Prefs.getStringList(kFavProductIds);
    if (ids == null && legacy != null && legacy.isNotEmpty) {
      ids = legacy;
      Prefs.setStringList(_favKey, legacy);
      Prefs.setStringList(kFavProductIds, const []);
    }
    cachedFavouriteProducts = ids ?? [];
    emit(ProductsFavouriteListUpdated(List.of(cachedFavouriteProducts)));
  }

  /// Rebuilds the local hearts from Firestore (after login, reinstall or a
  /// new phone). One small read; keeps the local copy if offline.
  Future<void> syncFavourites() async {
    final result = await productRepo.getUserFavouriteIds();
    result.fold((_) {}, (ids) => _saveFavourites(ids));
  }

  void _saveFavourites(List<String> ids) {
    cachedFavouriteProducts = ids;
    Prefs.setStringList(_favKey, ids);
    if (!isClosed) emit(ProductsFavouriteListUpdated(List.of(ids)));
  }

//GET
  Future<void> getProducts() async {
    emit(ProductsLoading());
    final result = await productRepo.getProducts();
    result.fold((l) => emit(ProductsFailure(l.message)), (products) {
      allProducts = products;
      emit(ProductsSuccess(products));
    });
  }

  Future<void> getBestSealingProducts() async {
    emit(ProductsLoading());
    final result = await productRepo.getBestSellingProducts();
    result.fold((l) => emit(ProductsFailure(l.message)), (products) {
      bestSellingProducts = products;
      emit(ProductsSuccess(products));
    });
  }

  Future<void> getFeaturedProducts() async {
    emit(ProductsLoading());
    final result = await productRepo.getFeaturedProducts();
    result.fold((l) => emit(ProductsFailure(l.message)), (products) {
      featuredProducts = products;
      emit(ProductsSuccess(products));
    });
  }

  Future<void> getUserFavouriteProducts() async {
    emit(ProductsLoading());
    final result = await productRepo.getUserFavouriteProducts();
    result.fold((l) => emit(ProductsFailure(l.message)), (products) {
      emit(ProductsSuccess(products));
    });
  }

  //ADD

  /// Heart turns on immediately; Firestore is written in the background and
  /// the heart turns back off if that fails.
  Future<void> addProductToFavourite({
    required FavouriteProductModel favProductModel,
  }) async {
    final id = favProductModel.docId;
    final before = List.of(cachedFavouriteProducts);
    if (!before.contains(id)) _saveFavourites([...before, id]);

    final result = await productRepo.addProductToFavourite(
        favProductModel: favProductModel);
    result.fold(
      (failure) {
        _saveFavourites(before);
        emit(ProductFavouriteFailure(failure.message));
      },
      (_) => emit(ProductFavouriteSuccess()),
    );
  }

//REMOVE
  /// Heart turns off immediately; restored if the Firestore delete fails.
  Future<void> removeProductFromFavourite({required String productId}) async {
    final before = List.of(cachedFavouriteProducts);
    _saveFavourites(before.where((id) => id != productId).toList());

    final result =
        await productRepo.removeProductFromFavourite(productId: productId);
    result.fold(
      (failure) {
        _saveFavourites(before);
        emit(ProductFavouriteFailure(failure.message));
      },
      (_) => emit(ProductFavouriteSuccess()),
    );
  }

//UPDATE
}
