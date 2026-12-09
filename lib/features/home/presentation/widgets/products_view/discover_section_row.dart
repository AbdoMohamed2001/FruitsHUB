import 'package:flutter/material.dart';

import '../../../../../core/entities/product_entity.dart';
import '../../../../../core/utils/constants.dart';
import '../best_seller_item.dart';
import 'discover_section_header.dart';

/// Section title with "More" and a horizontal row of product cards.
class DiscoverSectionRow extends StatelessWidget {
  const DiscoverSectionRow({
    super.key,
    required this.title,
    required this.products,
    this.onSeeAll,
  });

  static const _cardWidth = 160.0;
  static const _maxItems = 10;

  final String title;
  final List<ProductEntity> products;
  final VoidCallback? onSeeAll;

  @override
  Widget build(BuildContext context) {
    final items = products.take(_maxItems).toList();
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DiscoverSectionHeader(
            title: title,
            onSeeAll: products.length > 2 ? onSeeAll : null,
          ),
          const SizedBox(height: 10),
          SizedBox(
            // Same proportions as the grid cards (aspect ratio 0.62).
            height: _cardWidth / 0.62,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding:
                  const EdgeInsets.symmetric(horizontal: kHorizontalPadding),
              itemCount: items.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (_, i) => SizedBox(
                width: _cardWidth,
                child: BestSellerItem(productEntity: items[i]),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
