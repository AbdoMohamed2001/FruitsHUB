import 'package:flutter/material.dart';

import '../../../../../core/utils/app_theme.dart';
import '../../../../../core/utils/text_styles.dart';
import '../../../../../generated/l10n.dart';

/// Square back button with a centred "Product details" title.
class ProductDetailsTopBar extends StatelessWidget {
  const ProductDetailsTopBar({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
      child: Row(
        children: [
          Material(
            color: colors.surface,
            borderRadius: BorderRadius.circular(14),
            child: InkWell(
              borderRadius: BorderRadius.circular(14),
              onTap: () => Navigator.maybePop(context),
              child: SizedBox(
                width: 46,
                height: 46,
                child: Icon(Icons.arrow_back_rounded,
                    size: 22, color: colors.onSurface),
              ),
            ),
          ),
          Expanded(
            child: Text(
              S.of(context).productDetails,
              textAlign: TextAlign.center,
              style: TextStyles.textStyle16Bold,
            ),
          ),
          // Balances the back button so the title stays centred.
          const SizedBox(width: 46),
        ],
      ),
    );
  }
}
