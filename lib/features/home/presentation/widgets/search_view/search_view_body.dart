import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruits_app/core/utils/widgets/custom_search_bar.dart';
import 'package:fruits_app/features/home/presentation/widgets/best_selling_grid_view.dart';
import 'package:fruits_app/generated/l10n.dart';

import '../../cubits/recent_searches_cubit/recent_searches_cubit.dart';
import '../../cubits/search_cubit/search_cubit.dart';
import 'recent_searches_section.dart';
import 'search_message.dart';

/// Search box, then: recent searches (empty box), results, or a message.
class SearchViewBody extends StatefulWidget {
  const SearchViewBody({super.key});

  @override
  State<SearchViewBody> createState() => _SearchViewBodyState();
}

class _SearchViewBodyState extends State<SearchViewBody> {
  final _controller = TextEditingController();
  late final _search = context.read<SearchCubit>();
  late final _recent = context.read<RecentSearchesCubit>();

  @override
  void dispose() {
    // Leaving after a search that found something counts as a real search.
    final query = _controller.text.trim();
    if (query.isNotEmpty && _search.searchResults.isNotEmpty) {
      _recent.add(query);
    }
    _controller.dispose();
    super.dispose();
  }

  void _searchFor(String query) {
    _controller.value = TextEditingValue(
      text: query,
      selection: TextSelection.collapsed(offset: query.length),
    );
    _search.search(query);
    _recent.add(query);
    FocusScope.of(context).unfocus();
  }

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      // Hide the keyboard when the user scrolls the results.
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
            child: CustomSearchBar(
              controller: _controller,
              onSubmitted: _recent.add,
            ),
          ),
        ),
        BlocBuilder<SearchCubit, SearchState>(
          builder: (context, state) {
            final s = S.of(context);
            return switch (state) {
              SearchInitial() => SliverToBoxAdapter(
                  child: RecentSearchesSection(onSelected: _searchFor),
                ),
              SearchLoading() => const SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.only(top: 60),
                    child: Center(child: CircularProgressIndicator()),
                  ),
                ),
              SearchFailure(:final message) => SliverToBoxAdapter(
                  child: SearchMessage(title: message, showCross: true),
                ),
              SearchSuccess(:final products) when products.isEmpty =>
                SliverToBoxAdapter(
                  child: SearchMessage(
                    title: s.noSearchResults,
                    subtitle: s.infoNotAvailable,
                    showCross: true,
                  ),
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
