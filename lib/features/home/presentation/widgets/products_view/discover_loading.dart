import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../core/utils/functions/get_dummy_products.dart';
import 'discover_section_row.dart';

/// Skeleton placeholder: two fake rows while products load.
class DiscoverLoadingSkeleton extends StatelessWidget {
  const DiscoverLoadingSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final dummy = getDummyProducts();
    return Skeletonizer(
      child: Column(
        children: [
          DiscoverSectionRow(title: 'Recommended', products: dummy),
          DiscoverSectionRow(title: 'New arrivals', products: dummy),
        ],
      ),
    );
  }
}
