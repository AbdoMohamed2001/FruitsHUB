import 'package:flutter/material.dart';

import '../../../../../../core/entities/product_entity.dart';
import '../../../../../../core/utils/functions/stream_user_favourite.dart';
import '../../../../../../core/utils/widgets/empty_state_view.dart';
import '../../../../../../generated/l10n.dart';
import 'favourites_grid.dart';
import 'favourites_loading_grid.dart';

class UserFavouriteViewViewBody extends StatefulWidget {
  const UserFavouriteViewViewBody({super.key});

  @override
  State<UserFavouriteViewViewBody> createState() =>
      _UserFavouriteViewViewBodyState();
}

class _UserFavouriteViewViewBodyState extends State<UserFavouriteViewViewBody> {
  // Created once so rebuilds don't restart the Firestore listener.
  late final Stream<List<ProductEntity>> _favourites = streamUserFavourites();

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<ProductEntity>>(
      stream: _favourites,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return EmptyStateView(
            icon: Icons.wifi_off_rounded,
            title: S.of(context).somethingWentWrong,
          );
        }
        if (!snapshot.hasData) return const FavouritesLoadingGrid();

        final products = snapshot.data!;
        if (products.isEmpty) {
          return EmptyStateView(
            icon: Icons.favorite_border_rounded,
            title: S.of(context).noFavourites,
            subtitle: S.of(context).noFavouritesHint,
          );
        }
        return FavouritesGrid(products: products);
      },
    );
  }
}
