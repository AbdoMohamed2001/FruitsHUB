import 'package:flutter/material.dart';

import '../../../../../core/utils/app_theme.dart';
import '../../../../../core/utils/text_styles.dart';
import '../../../domain/entities/card_brand.dart';

/// Small logo tile for one payment brand; outlined in primary when selected.
class CardBrandTile extends StatelessWidget {
  const CardBrandTile({
    super.key,
    required this.brand,
    required this.isSelected,
    required this.onTap,
  });

  final CardBrand brand;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        height: 46,
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(horizontal: 6),
        decoration: BoxDecoration(
          color: Colors.white, // logos read best on white in both themes
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? colors.primary : colors.outlineVariant,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: FittedBox(
          child: Text(
            brand.label,
            style: TextStyles.label.copyWith(
              color: brand.color,
              fontStyle:
                  brand == CardBrand.visa ? FontStyle.italic : FontStyle.normal,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ),
    );
  }
}
