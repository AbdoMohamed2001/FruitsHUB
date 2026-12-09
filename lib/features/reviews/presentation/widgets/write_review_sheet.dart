import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/services/get_it_services_locator.dart';
import '../../../../core/utils/app_theme.dart';
import '../../domain/entities/product_review_entity.dart';
import '../../domain/repos/reviews_repo.dart';
import '../cubits/add_review_cubit/add_review_cubit.dart';
import 'write_review_form.dart';

/// Opens the write/edit review sheet. [existing] pre-fills the user's own
/// review so they can edit it. Returns true when a review was posted.
Future<bool?> showWriteReviewSheet(
  BuildContext context, {
  required String productId,
  ProductReviewEntity? existing,
}) {
  return showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    backgroundColor: context.colors.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
    ),
    builder: (_) => BlocProvider(
      create: (_) => AddReviewCubit(getIt<ReviewsRepo>()),
      child: WriteReviewForm(productId: productId, existing: existing),
    ),
  );
}
