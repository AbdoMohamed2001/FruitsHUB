import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruits_app/core/entities/product_entity.dart';
import 'package:fruits_app/features/product/presentation/widgets/product_details_view_body.dart';
import 'package:fruits_app/generated/l10n.dart';

import '../../../../core/services/get_it_services_locator.dart';
import '../../../../core/utils/widgets/custom_button.dart';
import '../../../reviews/domain/repos/reviews_repo.dart';
import '../../../reviews/presentation/cubits/product_reviews_cubit/product_reviews_cubit.dart';
import '../../../home/presentation/cubits/cart_cubit/cart_cubit.dart';

class ProductDetailsView extends StatelessWidget {
  const ProductDetailsView({super.key, required this.productEntity});

  final ProductEntity productEntity;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ProductReviewsCubit(getIt<ReviewsRepo>())
        ..watchReviews(productEntity.uniqueId),
      child: Scaffold(
        bottomNavigationBar: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            child: CustomButton(
              text: S.of(context).addToCart,
              icon: Icons.shopping_bag_outlined,
              onPressed: () =>
                  context.read<CartCubit>().addProductToCart(productEntity),
            ),
          ),
        ),
        body: ProductDetailsViewBody(productEntity: productEntity),
      ),
    );
  }
}
