import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/cubits/products_cubit/products_cubit.dart';
import '../../../../core/entities/product_entity.dart';
import '../../../../core/utils/constants.dart';
import '../../../../core/utils/widgets/app_bar_with_notification.dart';
import '../cubits/cart_cubit/cart_cubit.dart';
import '../widgets/best_selling_grid_view.dart';

/// Full grid for one Discover section ("More" tapped).
class ProductsSectionView extends StatelessWidget {
  const ProductsSectionView({
    super.key,
    required this.title,
    required this.products,
  });

  final String title;
  final List<ProductEntity> products;

  /// Pushes the page, passing along the cubits the product cards need.
  static void open(
    BuildContext context, {
    required String title,
    required List<ProductEntity> products,
  }) {
    final cartCubit = context.read<CartCubit>();
    final productsCubit = context.read<ProductsCubit>();
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => MultiBlocProvider(
          providers: [
            BlocProvider.value(value: cartCubit),
            BlocProvider.value(value: productsCubit),
          ],
          child: ProductsSectionView(title: title, products: products),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBarWithNotification(title: title, containsLeading: true),
      body: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(
                kHorizontalPadding, 8, kHorizontalPadding, 24),
            sliver: BestSellingGridView(products: products),
          ),
        ],
      ),
    );
  }
}
