import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';

import '../../../../../core/entities/product_entity.dart';
import '../../../../../core/repos/products_repos/product_repo.dart';
import '../../../../../core/services/get_it_services_locator.dart';
import '../categories_cubit/categories_cubit.dart';

part 'search_state.dart';

/// Searches products on the device: all products are loaded once (cached
/// by the repository) and filtered locally, so results appear as you type
/// and match any part of the name in Arabic, English or Malay, or the
/// category, ignoring case.
class SearchCubit extends Cubit<SearchState> {
  SearchCubit(this.productRepo) : super(SearchInitial());

  final ProductRepo productRepo;
  List<ProductEntity> searchResults = [];

  Timer? _debounce;
  String _lastQuery = '';

  /// Called on every keystroke; waits briefly so fast typing doesn't run a
  /// search per letter.
  void searchFruits(String query) {
    _debounce?.cancel();
    _debounce = Timer(
      const Duration(milliseconds: 250),
      () => search(query),
    );
  }

  Future<void> search(String query) async {
    final normalized = _normalize(query);
    _lastQuery = normalized;
    if (normalized.isEmpty) {
      searchResults = [];
      emit(SearchInitial());
      return;
    }

    emit(SearchLoading());
    final result = await productRepo.getProducts();
    // Ignore results for an older query.
    if (isClosed || normalized != _lastQuery) return;

    result.fold(
      (failure) => emit(SearchFailure(message: failure.message)),
      (products) {
        final words = normalized.split(' ');
        searchResults = products.where((p) => _matches(p, words)).toList()
          ..sort((a, b) => b.salesCount.compareTo(a.salesCount));
        emit(SearchSuccess(products: searchResults));
      },
    );
  }

  /// A product matches when every typed word appears somewhere in its
  /// searchable text.
  bool _matches(ProductEntity product, List<String> words) {
    final haystack = _searchableText(product);
    return words.every(haystack.contains);
  }

  final _searchableCache = Expando<String>();

  String _searchableText(ProductEntity product) {
    return _searchableCache[product] ??= _normalize([
      product.localizedName.en,
      product.localizedName.ar,
      product.localizedName.my,
      product.category,
      // Category name in every language, so "عطور" or "perfume" both work.
      ...?_categoryLabels(product.category),
    ].join(' '));
  }

  List<String>? _categoryLabels(String id) {
    final name = getIt<CategoriesCubit>().byId(id)?.name;
    return name == null ? null : [name.en, name.ar, name.my];
  }

  /// Lower-cases, trims, collapses spaces and unifies common Arabic letter
  /// variants (أ/إ/آ → ا, ة → ه, ى → ي) and removes diacritics, so "عبايه"
  /// finds "عباية".
  static String _normalize(String input) {
    var s = input.toLowerCase().trim();
    s = s.replaceAll(RegExp('[ً-ْـ]'), ''); // tashkeel, tatweel
    s = s
        .replaceAll(RegExp('[أإآ]'), 'ا')
        .replaceAll('ة', 'ه')
        .replaceAll('ى', 'ي');
    return s.replaceAll(RegExp(r'\s+'), ' ');
  }

  @override
  Future<void> close() {
    _debounce?.cancel();
    return super.close();
  }
}
