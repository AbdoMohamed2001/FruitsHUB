import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/utils/text_styles.dart';
import '../../../../../generated/l10n.dart';
import '../../cubits/discover_cubit/discover_cubit.dart';
import '../../views/products_section_view.dart';
import 'discover_loading.dart';
import 'discover_section_row.dart';

/// The Discover rows: skeleton while loading, retry on error, then sections.
class DiscoverSectionsSliver extends StatelessWidget {
  const DiscoverSectionsSliver({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DiscoverCubit, DiscoverState>(
      builder: (context, state) => switch (state) {
        DiscoverLoading() =>
          const SliverToBoxAdapter(child: DiscoverLoadingSkeleton()),
        DiscoverFailure(:final message) => SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 48),
              child: Column(
                children: [
                  Text(message, style: TextStyles.textStyle13Regular),
                  TextButton.icon(
                    onPressed: context.read<DiscoverCubit>().load,
                    icon: const Icon(Icons.refresh_rounded),
                    label: Text(S.of(context).retry),
                  ),
                ],
              ),
            ),
          ),
        DiscoverSuccess(:final sections) => SliverList.builder(
            itemCount: sections.length,
            itemBuilder: (context, i) {
              final section = sections[i];
              // S.of(context) makes this row rebuild on language change.
              final title = section.title(S.of(context));
              return DiscoverSectionRow(
                title: title,
                products: section.products,
                onSeeAll: () => ProductsSectionView.open(
                  context,
                  title: title,
                  products: section.products,
                ),
              );
            },
          ),
      },
    );
  }
}
