import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruits_app/features/home/presentation/widgets/offer_card.dart';

import '../../../../core/repos/products_repos/product_repo.dart';
import '../../../../core/services/get_it_services_locator.dart';
import '../cubits/offers_cubit/offers_cubit.dart';

class OfferListView extends StatelessWidget {
  const OfferListView({super.key});

  // Deep brand tones that keep white text readable.
  static const _cardColors = [
    Color(0xff1E1E24), // ink
    Color(0xff6B4BC4), // violet
    Color(0xff3B3550), // dusk
    Color(0xff6E5A45), // sand
    Color(0xff2F4858), // slate
  ];

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => OffersCubit(getIt.get<ProductRepo>())..getOffers(),
      child: SizedBox(
        height: 158,
        width: double.infinity,
        child: BlocBuilder<OffersCubit, OffersState>(
          builder: (context, state) {
            return switch (state) {
              OffersLoading() =>
                const Center(child: CircularProgressIndicator()),
              OffersFailure() => const SizedBox.shrink(),
              OffersSuccess(:final products) => ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: products.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (_, index) => OfferCard(
                    product: products[index],
                    bgColor: _cardColors[index % _cardColors.length],
                  ),
                ),
            };
          },
        ),
      ),
    );
  }
}
