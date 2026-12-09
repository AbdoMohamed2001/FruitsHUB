import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/utils/constants.dart';
import '../../../../../core/utils/text_styles.dart';
import '../../../../../generated/l10n.dart';
import '../../cubits/all_products_cubit/all_products_cubit.dart';
import '../best_selling_grid_view.dart';
import 'all_products_footer.dart';

/// "Our products" title, the paged product grid, and a loading/retry footer.
/// The next page is requested by the home scroll view near the bottom.
class AllProductsSliver extends StatelessWidget {
  const AllProductsSliver({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverMainAxisGroup(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
                kHorizontalPadding, 4, kHorizontalPadding, 12),
            child: Text(S.of(context).ourProducts,
                style: TextStyles.textStyle16Bold),
          ),
        ),
        BlocBuilder<AllProductsCubit, AllProductsState>(
          builder: (context, state) => SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: kHorizontalPadding),
            sliver: BestSellingGridView(products: state.products),
          ),
        ),
        const SliverToBoxAdapter(child: AllProductsFooter()),
      ],
    );
  }
}
