import 'package:flutter/material.dart';

import '../../../domain/entities/card_brand.dart';
import 'card_brand_tile.dart';

/// Row of the 4 payment brands.
class CardBrandSelector extends StatelessWidget {
  const CardBrandSelector({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  final CardBrand selected;
  final ValueChanged<CardBrand> onSelected;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (final brand in CardBrand.values) ...[
          if (brand != CardBrand.values.first) const SizedBox(width: 8),
          Expanded(
            child: CardBrandTile(
              brand: brand,
              isSelected: brand == selected,
              onTap: () => onSelected(brand),
            ),
          ),
        ],
      ],
    );
  }
}
