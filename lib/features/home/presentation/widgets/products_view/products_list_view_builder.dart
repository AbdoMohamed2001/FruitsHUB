import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruits_app/core/utils/functions/get_dummy_products.dart';
import 'package:fruits_app/features/home/presentation/widgets/products_view/products_list_view.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../core/repos/products_repos/product_repo.dart';
import '../../../../../core/services/get_it_services_locator.dart';
import '../../../../../core/utils/text_styles.dart';
import '../../cubits/latest_products_cubit/latest_products_cubit.dart';

/// "Our products": the newest products from Firestore, in a horizontal list.
class ProductsListViewBuilder extends StatelessWidget {
  const ProductsListViewBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          LatestProductsCubit(getIt.get<ProductRepo>())..getLatestProducts(),
      child: BlocBuilder<LatestProductsCubit, LatestProductsState>(
        builder: (context, state) {
          return SliverToBoxAdapter(
            child: switch (state) {
              LatestProductsLoading() => Skeletonizer(
                  child: ProductsListView(products: getDummyProducts()),
                ),
              LatestProductsFailure(:final message) => _ErrorRetry(
                  message: message,
                  onRetry: () =>
                      context.read<LatestProductsCubit>().getLatestProducts(),
                ),
              LatestProductsSuccess(:final products) =>
                ProductsListView(products: products),
            },
          );
        },
      ),
    );
  }
}

class _ErrorRetry extends StatelessWidget {
  const _ErrorRetry({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: ProductsListView.height,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(message, style: TextStyles.textStyle13Regular),
            IconButton(onPressed: onRetry, icon: const Icon(Icons.refresh)),
          ],
        ),
      ),
    );
  }
}
