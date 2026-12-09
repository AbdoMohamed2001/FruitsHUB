import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruits_app/core/utils/text_styles.dart';
import 'package:fruits_app/core/utils/widgets/custom_search_bar.dart';
import 'package:fruits_app/features/home/presentation/widgets/best_selling_grid_view.dart';
import 'package:fruits_app/generated/l10n.dart';

import '../../../../../core/utils/app_theme.dart';
import '../../cubits/search_cubit/search_cubit.dart';

class SearchViewBody extends StatelessWidget {
  const SearchViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      // Hide the keyboard when the user scrolls the results.
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      slivers: [
        const SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.fromLTRB(16, 12, 16, 16),
            child: CustomSearchBar(),
          ),
        ),
        BlocBuilder<SearchCubit, SearchState>(
          builder: (context, state) {
            return switch (state) {
              SearchInitial() => _Message(
                  icon: Icons.search_rounded,
                  title: S.of(context).search,
                  subtitle: S.of(context).searchHint,
                ),
              SearchLoading() => const SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.only(top: 60),
                    child: Center(child: CircularProgressIndicator()),
                  ),
                ),
              SearchFailure(:final message) => _Message(
                  icon: Icons.wifi_off_rounded,
                  title: message,
                ),
              SearchSuccess(:final products) when products.isEmpty => _Message(
                  icon: Icons.search_off_rounded,
                  title: S.of(context).noSearchResults,
                  subtitle: S.of(context).infoNotAvailable,
                ),
              SearchSuccess(:final products) => SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                  sliver: BestSellingGridView(products: products),
                ),
            };
          },
        ),
      ],
    );
  }
}

class _Message extends StatelessWidget {
  const _Message({required this.icon, required this.title, this.subtitle});

  final IconData icon;
  final String title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(32, 60, 32, 24),
        child: Column(
          children: [
            Container(
              width: 84,
              height: 84,
              decoration: BoxDecoration(
                color: colors.surface,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 38, color: colors.onSurfaceVariant),
            ),
            const SizedBox(height: 16),
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyles.textStyle16Bold,
            ),
            if (subtitle != null) ...[
              const SizedBox(height: 6),
              Text(
                subtitle!,
                textAlign: TextAlign.center,
                style: TextStyles.textStyle13SemiBold
                    .copyWith(color: colors.onSurfaceVariant, height: 1.6),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
