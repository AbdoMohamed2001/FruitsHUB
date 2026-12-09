import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/cubits/products_cubit/products_cubit.dart';
import '../../../../core/entities/product_entity.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/functions/build_error_bar.dart';
import '../../../../generated/l10n.dart';
import '../../data/models/fav_product_model.dart';

/// Round heart button that adds/removes a product from favourites.
/// Needs a [ProductsCubit] above it.
class FavouriteButton extends StatelessWidget {
  const FavouriteButton({
    super.key,
    required this.productEntity,
    this.size = 18,
    this.backgroundColor,
  });

  final ProductEntity productEntity;
  final double size;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductsCubit, ProductsState>(
      builder: (context, state) {
        final cubit = context.watch<ProductsCubit>();
        final productId = productEntity.docId;
        final isFavourite = cubit.cachedFavouriteProducts.contains(productId);
        return Material(
          color: backgroundColor ?? Colors.white.withValues(alpha: 0.9),
          shape: const CircleBorder(),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: () {
              if (isFavourite) {
                cubit.removeProductFromFavourite(productId: productId);
                showSnackBar(context, S.of(context).removedFromFavourites,
                    icon: Icons.heart_broken_outlined);
              } else {
                cubit.addProductToFavourite(
                  favProductModel: FavouriteProductModel(
                    docId: productEntity.docId,
                    name: productEntity.name,
                    price: productEntity.price,
                    imageUrl: productEntity.imageUrl ?? '',
                  ),
                );
                showSnackBar(context, S.of(context).addedToFavourites,
                    type: AppSnackBarType.success,
                    icon: Icons.favorite_rounded);
              }
            },
            child: Padding(
              padding: EdgeInsets.all(size * 0.4),
              child: Icon(
                isFavourite ? Icons.favorite : Icons.favorite_border_rounded,
                size: size,
                color: isFavourite ? AppColors.sale : AppColors.ink,
              ),
            ),
          ),
        );
      },
    );
  }
}
