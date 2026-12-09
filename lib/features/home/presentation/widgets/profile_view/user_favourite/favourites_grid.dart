import 'package:flutter/material.dart';

import '../../../../../../core/entities/product_entity.dart';
import '../../best_selling_grid_view.dart';

/// Favourite products in the same 2-column grid as the rest of the app.
class FavouritesGrid extends StatelessWidget {
  const FavouritesGrid({super.key, required this.products});

  final List<ProductEntity> products;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          sliver: BestSellingGridView(products: products),
        ),
      ],
    );
  }
}
