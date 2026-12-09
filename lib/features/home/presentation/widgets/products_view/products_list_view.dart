import 'package:flutter/material.dart';

import '../../../../../core/entities/product_entity.dart';
import 'products_list_view_item.dart';

class ProductsListView extends StatelessWidget {
  const ProductsListView({super.key, required this.products});
  final List<ProductEntity> products;

  static const double height = 200;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(vertical: 4),
        itemBuilder: (_, i) => ProductsListViewItem(
          productEntity: products[i],
        ),
        separatorBuilder: (_, i) => const SizedBox(width: 10),
        itemCount: products.length,
      ),
    );
  }
}
