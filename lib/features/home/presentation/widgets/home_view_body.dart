import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruits_app/core/cubits/products_cubit/products_cubit.dart';

import 'package:fruits_app/features/home/presentation/widgets/user_data.dart';
import '../../../../core/repos/products_repos/product_repo.dart';
import '../../../../core/services/get_it_services_locator.dart';
import '../../../../core/utils/constants.dart';
import '../../../../core/utils/text_styles.dart';
import '../../../../generated/l10n.dart';
import '../../../../core/utils/widgets/best_seller_widget.dart';
import '../../../../core/utils/widgets/scroll_to_top_button.dart';
import '../cubits/all_products_cubit/all_products_cubit.dart';
import '../cubits/category_products_cubit/category_products_cubit.dart';
import 'all_products/all_products_sliver.dart';
import 'best_selling_grid_view_builder.dart';
import 'categories/category_chips_list.dart';
import 'categories/category_products_sliver.dart';
import 'offer_list_view.dart';

class HomeViewBody extends StatefulWidget {
  const HomeViewBody({
    super.key,
  });

  @override
  State<HomeViewBody> createState() => _HomeViewBodyState();
}

class _HomeViewBodyState extends State<HomeViewBody> {
  late final AllProductsCubit _allProductsCubit =
      AllProductsCubit(getIt.get<ProductRepo>())..loadMore();
  late final CategoryProductsCubit _categoryCubit =
      CategoryProductsCubit(getIt.get<ProductRepo>());
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    context.read<ProductsCubit>().getBestSealingProducts();
  }

  @override
  void dispose() {
    _allProductsCubit.close();
    _categoryCubit.close();
    _scrollController.dispose();
    super.dispose();
  }

  /// Loads the next "Our products" page when the user nears the bottom.
  bool _onScroll(ScrollNotification notification) {
    if (notification.metrics.axis == Axis.vertical &&
        notification.metrics.extentAfter < 600 &&
        _categoryCubit.state.selected.isAll) {
      _allProductsCubit.loadMore();
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: _categoryCubit),
        BlocProvider.value(value: _allProductsCubit),
      ],
      child: Stack(
        children: [
          NotificationListener<ScrollNotification>(
            onNotification: _onScroll,
            child: CustomScrollView(
              controller: _scrollController,
              slivers: [
                //UserData (header, headline, search)
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: kHorizontalPadding),
                    child: UserDataWidget(),
                  ),
                ),
                //Categories
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsetsDirectional.only(
                        start: kHorizontalPadding, bottom: 12),
                    child: const CategoryChipsList(),
                  ),
                ),
                //Content: home sections for "All", otherwise the category grid
                BlocBuilder<CategoryProductsCubit, CategoryProductsState>(
                  buildWhen: (previous, current) =>
                      previous.selected != current.selected,
                  builder: (context, state) {
                    if (state.selected.isAll) return const _HomeSections();
                    S.of(context); // rebuild the title on language change
                    return SliverMainAxisGroup(
                      slivers: [
                        SliverToBoxAdapter(
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(
                                kHorizontalPadding, 4, kHorizontalPadding, 12),
                            child: Text(
                              state.selected.label,
                              style: TextStyles.textStyle16Bold,
                            ),
                          ),
                        ),
                        const SliverPadding(
                          padding: EdgeInsets.fromLTRB(
                              kHorizontalPadding, 0, kHorizontalPadding, 24),
                          sliver: CategoryProductsSliver(),
                        ),
                      ],
                    );
                  },
                ),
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

/// Offers + best sellers, shown when the "All" category is selected.
class _HomeSections extends StatelessWidget {
  const _HomeSections();

  @override
  Widget build(BuildContext context) {
    return SliverMainAxisGroup(
      slivers: [
        //OfferListView
        SliverToBoxAdapter(
          child: Padding(
            padding:
                const EdgeInsetsDirectional.only(start: kHorizontalPadding),
            child: OfferListView(),
          ),
        ),
        //BestSellerWidget
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: kHorizontalPadding),
            child: BestSellerWidget(
              pageRouteName: '/best_sealing',
              spaceBeforeWidget: 20,
              spaceAfter: 12,
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(
              kHorizontalPadding, 0, kHorizontalPadding, 24),
          sliver: BestSellingGridViewBuilder(),
        ),
        //Our products (paged, loads more on scroll)
        const AllProductsSliver(),
      ],
    );
  }
}
