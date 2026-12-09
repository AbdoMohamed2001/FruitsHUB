import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../core/utils/app_theme.dart';
import '../../../../../core/utils/functions/get_dummy_products.dart';
import '../../../../../core/utils/text_styles.dart';
import '../../../../../generated/l10n.dart';
import '../../cubits/category_products_cubit/category_products_cubit.dart';
import '../best_selling_grid_view.dart';

/// Products of the selected category, as a 2-column grid sliver.
class CategoryProductsSliver extends StatelessWidget {
  const CategoryProductsSliver({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CategoryProductsCubit, CategoryProductsState>(
      builder: (context, state) {
        if (state.isLoading) {
          return Skeletonizer.sliver(
            child: BestSellingGridView(products: getDummyProducts()),
          );
        }
        if (state.error != null) {
          return _Message(
            icon: Icons.wifi_off_rounded,
            text: state.error!,
            action: TextButton(
              onPressed: context.read<CategoryProductsCubit>().retry,
              child: Text(S.of(context).retry),
            ),
          );
        }
        if (state.products.isEmpty) {
          return _Message(
            icon: Icons.inventory_2_outlined,
            text: S.of(context).noProductsInCategory,
          );
        }
        return BestSellingGridView(products: state.products);
      },
    );
  }
}

class _Message extends StatelessWidget {
  const _Message({required this.icon, required this.text, this.action});

  final IconData icon;
  final String text;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 48),
        child: Column(
          children: [
            Icon(icon, size: 48, color: context.colors.onSurfaceVariant),
            const SizedBox(height: 12),
            Text(
              text,
              textAlign: TextAlign.center,
              style: TextStyles.textStyle13SemiBold
                  .copyWith(color: context.colors.onSurfaceVariant),
            ),
            if (action != null) action!,
          ],
        ),
      ),
    );
  }
}
