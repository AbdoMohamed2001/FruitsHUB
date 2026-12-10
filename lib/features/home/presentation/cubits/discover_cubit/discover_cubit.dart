import 'dart:math';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/entities/product_entity.dart';
import '../../../../../core/repos/products_repos/product_repo.dart';
import '../../../../../generated/l10n.dart';
import '../categories_cubit/categories_cubit.dart';

part 'discover_state.dart';

/// Builds the Discover screen's sections (recommended, new arrivals, on sale,
/// one row per category) from the cached product list, so the whole screen
/// costs a single Firestore read that search and favourites already share.
class DiscoverCubit extends Cubit<DiscoverState> {
  DiscoverCubit(this.productRepo, this.categoriesCubit)
      : super(const DiscoverLoading());

  final ProductRepo productRepo;
  final CategoriesCubit categoriesCubit;

  Future<void> load() async {
    emit(const DiscoverLoading());
    // Both run at the same time; categories are usually cached already
    // (loaded during the splash).
    final productsFuture = productRepo.getProducts();
    await categoriesCubit.load();
    final result = await productsFuture;
    if (isClosed) return;
    result.fold(
      (failure) => emit(DiscoverFailure(failure.message)),
      (products) => emit(DiscoverSuccess(_buildSections(products))),
    );
  }

  List<DiscoverSection> _buildSections(List<ProductEntity> all) {
    // Only products with a photo look good in a row.
    final products =
        all.where((p) => p.imageUrl?.trim().isNotEmpty ?? false).toList();

    final sections = <DiscoverSection>[
      DiscoverSection(
        title: (s) => s.recommendedForYou,
        products: _recommended(products),
      ),
      DiscoverSection(
        title: (s) => s.newArrivals,
        products: ([...products]
              ..sort((a, b) => b.createdAt.compareTo(a.createdAt)))
            .take(30)
            .toList(),
      ),
      DiscoverSection(
        title: (s) => s.onSale,
        products: (products.where((p) => p.hasDiscount).toList()
          ..sort((a, b) => b.discount.compareTo(a.discount))),
      ),
      for (final category in categoriesCubit.real)
        DiscoverSection(
          // Category labels read S.current, which is up to date by the
          // time the row rebuilds for the new locale.
          title: (_) => category.label,
          products: (products.where((p) => p.category == category.id).toList()
            ..sort((a, b) => b.salesCount.compareTo(a.salesCount))),
        ),
    ];
    return sections.where((s) => s.products.isNotEmpty).toList();
  }

  /// Popular products in a daily-shuffled order, so the row feels fresh
  /// each day without jumping around on every visit.
  List<ProductEntity> _recommended(List<ProductEntity> products) {
    final popular = [...products]
      ..sort((a, b) => b.salesCount.compareTo(a.salesCount));
    final now = DateTime.now();
    final daySeed = now.year * 1000 + now.month * 50 + now.day;
    return popular.take(30).toList()..shuffle(Random(daySeed));
  }
}
