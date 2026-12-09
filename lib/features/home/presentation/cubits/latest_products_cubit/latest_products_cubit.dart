import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/entities/product_entity.dart';
import '../../../../../core/repos/products_repos/product_repo.dart';

part 'latest_products_state.dart';

/// Loads the "Our products" horizontal list. Kept separate from
/// ProductsCubit so it doesn't overwrite the best-selling grid's state.
class LatestProductsCubit extends Cubit<LatestProductsState> {
  LatestProductsCubit(this.productRepo) : super(LatestProductsLoading());

  final ProductRepo productRepo;

  Future<void> getLatestProducts() async {
    emit(LatestProductsLoading());
    final result = await productRepo.getLatestProducts();
    result.fold(
      (failure) => emit(LatestProductsFailure(failure.message)),
      (products) => emit(LatestProductsSuccess(products)),
    );
  }
}
