import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/repos/products_repos/product_repo.dart';
import '../../../../../core/services/get_it_services_locator.dart';
import '../../../../../core/utils/constants.dart';
import '../../../../../core/utils/widgets/scroll_to_top_button.dart';
import '../../cubits/categories_cubit/categories_cubit.dart';
import '../../cubits/discover_cubit/discover_cubit.dart';
import 'discover_header.dart';
import 'discover_sections_sliver.dart';

/// Products tab = "Discover": title + search, then curated rows
/// (recommended, new arrivals, on sale, one per category).
class ProductsViewBody extends StatefulWidget {
  const ProductsViewBody({super.key});

  @override
  State<ProductsViewBody> createState() => _ProductsViewBodyState();
}

class _ProductsViewBodyState extends State<ProductsViewBody> {
  late final DiscoverCubit _cubit =
      DiscoverCubit(getIt.get<ProductRepo>(), getIt.get<CategoriesCubit>())
        ..load();
  final _scrollController = ScrollController();

  @override
  void dispose() {
    _cubit.close();
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _refresh() async {
    getIt.get<ProductRepo>().clearCache();
    await _cubit.load();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _cubit,
      child: Stack(
        children: [
          RefreshIndicator(
            onRefresh: _refresh,
            child: CustomScrollView(
              controller: _scrollController,
              slivers: const [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(
                        kHorizontalPadding, 8, kHorizontalPadding, 24),
                    child: DiscoverHeader(),
                  ),
                ),
                DiscoverSectionsSliver(),
                SliverToBoxAdapter(child: SizedBox(height: 16)),
              ],
            ),
          ),
          PositionedDirectional(
            end: 16,
            bottom: 16,
            child: ScrollToTopButton(controller: _scrollController),
          ),
        ],
      ),
    );
  }
}
