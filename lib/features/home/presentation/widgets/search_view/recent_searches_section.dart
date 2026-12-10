import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/utils/app_theme.dart';
import '../../../../../core/utils/text_styles.dart';
import '../../../../../generated/l10n.dart';
import '../../cubits/recent_searches_cubit/recent_searches_cubit.dart';
import 'recent_search_tile.dart';
import 'search_message.dart';

/// Shown while the search box is empty: recent searches with "Clear all",
/// or the start-searching illustration when there are none.
class RecentSearchesSection extends StatelessWidget {
  const RecentSearchesSection({super.key, required this.onSelected});

  /// Puts the tapped query in the search box and searches it.
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return BlocBuilder<RecentSearchesCubit, List<String>>(
      builder: (context, recent) {
        if (recent.isEmpty) {
          return SearchMessage(title: s.search, subtitle: s.searchEmptyHint);
        }
        final cubit = context.read<RecentSearchesCubit>();
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(s.recentSearches, style: TextStyles.title),
                  ),
                  TextButton(
                    onPressed: cubit.clearAll,
                    child: Text(
                      s.clearAll,
                      style: TextStyles.label
                          .copyWith(color: context.colors.primary),
                    ),
                  ),
                ],
              ),
              for (final query in recent)
                RecentSearchTile(
                  query: query,
                  onTap: () => onSelected(query),
                  onRemove: () => cubit.remove(query),
                ),
            ],
          ),
        );
      },
    );
  }
}
