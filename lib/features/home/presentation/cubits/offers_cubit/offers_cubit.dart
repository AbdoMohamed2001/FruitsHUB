import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/entities/product_entity.dart';
import '../../../../../core/repos/products_repos/product_repo.dart';

part 'offers_state.dart';

/// Loads the products shown in the home offer cards. Kept separate from
/// ProductsCubit so it doesn't overwrite the best-selling list's state.
class OffersCubit extends Cubit<OffersState> {
  OffersCubit(this.productRepo) : super(OffersLoading());

  final ProductRepo productRepo;

  Future<void> getOffers() async {
    emit(OffersLoading());
    final result = await productRepo.getOfferProducts();
    result.fold(
      (failure) => emit(OffersFailure(failure.message)),
      (products) => emit(OffersSuccess(products)),
    );
  }
}
