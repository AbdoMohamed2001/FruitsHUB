import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/repos/reviews_repo.dart';

part 'add_review_state.dart';

/// Posts (or edits) the signed-in user's review of one product.
class AddReviewCubit extends Cubit<AddReviewState> {
  AddReviewCubit(this.reviewsRepo) : super(AddReviewInitial());

  final ReviewsRepo reviewsRepo;

  Future<void> submit({
    required String productId,
    required int rating,
    required String comment,
  }) async {
    emit(AddReviewLoading());
    final result = await reviewsRepo.saveReview(
      productId: productId,
      rating: rating,
      comment: comment.trim(),
    );
    result.fold(
      (failure) => emit(AddReviewFailure(failure.message)),
      (_) => emit(AddReviewSuccess()),
    );
  }
}
