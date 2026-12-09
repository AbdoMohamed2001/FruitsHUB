import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/widgets/custom_app_bar.dart';
import '../../../../generated/l10n.dart';
import '../cubits/product_reviews_cubit/product_reviews_cubit.dart';
import '../widgets/reviews_view_body.dart';

/// All reviews of one product, with a "Write a review" button.
class ReviewsView extends StatelessWidget {
  const ReviewsView({super.key, required this.productId});

  final String productId;

  /// Pushes the screen, reusing the product details' live reviews cubit.
  static void open(BuildContext context, {required String productId}) {
    final cubit = context.read<ProductReviewsCubit>();
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => BlocProvider.value(
          value: cubit,
          child: ReviewsView(productId: productId),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: S.of(context).reviews),
      body: ReviewsViewBody(productId: productId),
    );
  }
}
