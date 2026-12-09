import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../core/cubits/products_cubit/products_cubit.dart';
import '../../../../../../generated/l10n.dart';
import 'profile_section.dart';
import 'profile_tile.dart';

/// Orders, payments and favourites. (Personal data opens from the header
/// card above, so it has no tile here.)
class ProfileAccountSection extends StatelessWidget {
  const ProfileAccountSection({super.key});

  @override
  Widget build(BuildContext context) {
    return ProfileSection(
      title: S.of(context).account,
      children: [
        ProfileTile(
          icon: Icons.receipt_long_outlined,
          title: S.of(context).myOrders,
          onTap: () => Navigator.pushNamed(context, '/orders'),
        ),
        ProfileTile(
          icon: Icons.account_balance_wallet_outlined,
          title: S.of(context).payments,
          onTap: () => Navigator.pushNamed(context, '/payments'),
        ),
        ProfileTile(
          icon: Icons.favorite_border_rounded,
          title: S.of(context).favourites,
          onTap: () => Navigator.pushNamed(
            context,
            '/favourites',
            arguments: context.read<ProductsCubit>(),
          ),
        ),
      ],
    );
  }
}
