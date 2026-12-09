import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../../core/utils/functions/get_dummy_products.dart';
import 'favourites_grid.dart';

/// Skeleton placeholder while favourites load.
class FavouritesLoadingGrid extends StatelessWidget {
  const FavouritesLoadingGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      child: FavouritesGrid(products: getDummyProducts()),
    );
  }
}
