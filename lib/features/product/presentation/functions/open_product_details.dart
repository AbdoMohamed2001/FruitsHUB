import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/cubits/products_cubit/products_cubit.dart';
import '../../../../core/entities/product_entity.dart';
import '../../../home/presentation/cubits/cart_cubit/cart_cubit.dart';

/// Opens the product details screen, passing along the cubits it needs.
void openProductDetails(BuildContext context, ProductEntity product) {
  ProductsCubit? productsCubit;
  try {
    productsCubit = context.read<ProductsCubit>();
  } catch (_) {
    // Not available here (e.g. opened from search); the heart is hidden.
  }
  Navigator.pushNamed(
    context,
    '/product_details',
    arguments: {
      'product': product,
      'cartCubit': context.read<CartCubit>(),
      if (productsCubit != null) 'productsCubit': productsCubit,
    },
  );
}
