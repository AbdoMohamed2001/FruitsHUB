import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/entities/product_entity.dart';
import '../../../../../core/repos/products_repos/product_repo.dart';

part 'all_products_state.dart';

/// Infinite "Our products" feed on the home screen. Loads [pageSize]
/// products at a time from Firestore, continuing after the last loaded one.
class AllProductsCubit extends Cubit<AllProductsState> {
  AllProductsCubit(this.productRepo) : super(const AllProductsState());

  final ProductRepo productRepo;
  static const pageSize = 10;

  Future<void> loadMore() async {
    if (state.isLoading || !state.hasMore) return;
    emit(state.copyWith(isLoading: true));
    final result = await productRepo.getProductsPage(
      startAfterId:
          state.products.isEmpty ? null : state.products.last.productId,
      limit: pageSize,
    );
    if (isClosed) return;
    result.fold(
      (failure) =>
          emit(state.copyWith(isLoading: false, error: failure.message)),
      (page) => emit(state.copyWith(
        products: [...state.products, ...page],
        isLoading: false,
        hasMore: page.length == pageSize,
      )),
    );
  }
}
