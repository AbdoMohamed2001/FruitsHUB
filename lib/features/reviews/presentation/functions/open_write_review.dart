import 'package:flutter/material.dart';

import '../../../../core/utils/functions/build_error_bar.dart';
import '../../../../generated/l10n.dart';
import '../../domain/entities/product_review_entity.dart';
import '../widgets/write_review_sheet.dart';

/// Shows the write/edit review sheet and a thank-you message after posting.
Future<void> openWriteReview(
  BuildContext context, {
  required String productId,
  ProductReviewEntity? existing,
}) async {
  final posted = await showWriteReviewSheet(
    context,
    productId: productId,
    existing: existing,
  );
  if (posted == true && context.mounted) {
    showSnackBar(context, S.of(context).reviewPosted,
        type: AppSnackBarType.success, icon: Icons.star_rounded);
  }
}
