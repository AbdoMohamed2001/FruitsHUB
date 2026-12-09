import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruits_app/core/utils/app_theme.dart';
import 'package:fruits_app/features/home/presentation/cubits/cart_cubit/cart_cubit.dart';
import 'package:fruits_app/generated/l10n.dart';

import '../../../../../core/entities/product_entity.dart';
import '../../../../../core/utils/text_styles.dart';

/// "Add to cart" button, or a − count + stepper once the product is in the
/// cart.
class CounterWidget extends StatelessWidget {
  final ProductEntity product;

  const CounterWidget({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final cartCubit = context.watch<CartCubit>();
    final colors = context.colors;
    final count = cartCubit.cartEntity.findCartItem(product)?.count ?? 0;

    if (count == 0) {
      return FilledButton(
        onPressed: () => cartCubit.addProductToCart(product),
        child: Text(S.of(context).addToCart),
      );
    }

    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: colors.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _StepButton(
            icon: Icons.remove_rounded,
            background: colors.surface,
            foreground: colors.onSurface,
            onTap: () => cartCubit.decreaseProductCount(product),
          ),
          SizedBox(
            width: 34,
            child: Text(
              '$count',
              textAlign: TextAlign.center,
              style: TextStyles.textStyle16Bold,
            ),
          ),
          _StepButton(
            icon: Icons.add_rounded,
            background: colors.primary,
            foreground: colors.onPrimary,
            onTap: () => cartCubit.increaseProductCount(product),
          ),
        ],
      ),
    );
  }
}

class _StepButton extends StatelessWidget {
  const _StepButton({
    required this.icon,
    required this.background,
    required this.foreground,
    required this.onTap,
  });

  final IconData icon;
  final Color background;
  final Color foreground;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: background,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          width: 30,
          height: 30,
          child: Icon(icon, size: 18, color: foreground),
        ),
      ),
    );
  }
}
