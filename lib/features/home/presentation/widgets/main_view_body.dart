import 'package:flutter/material.dart';
import 'package:fruits_app/generated/l10n.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruits_app/core/utils/functions/build_error_bar.dart';
import 'package:fruits_app/features/home/presentation/cubits/cart_cubit/cart_cubit.dart';
import 'package:fruits_app/core/cubits/products_cubit/products_cubit.dart';

import '../views/cart_view.dart';
import '../views/products_view.dart';
import '../views/profile_view.dart';
import 'home_view.dart';

class MainViewBody extends StatelessWidget {
  const MainViewBody({
    super.key,
    required this.currentViewIndex,
  });

  final int currentViewIndex;

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        // One message (not one per heart on screen) if a favourite couldn't
        // be saved; the heart has already been switched back.
        BlocListener<ProductsCubit, ProductsState>(
          listenWhen: (_, state) => state is ProductFavouriteFailure,
          listener: (context, _) => showSnackBar(
              context, S.of(context).somethingWentWrong,
              type: AppSnackBarType.error),
        ),
        BlocListener<CartCubit, CartState>(
          listener: (context, state) {
            if (state is CartProductAddedSuccess) {
              showSnackBar(context, S.of(context).addedToCart,
                  type: AppSnackBarType.success,
                  icon: Icons.add_shopping_cart_rounded);
            }
            if (state is CartItemRemovedSuccess) {
              showSnackBar(context, S.of(context).removedFromCart,
                  icon: Icons.remove_shopping_cart_outlined);
            }
          },
        ),
      ],
      child: IndexedStack(
        index: currentViewIndex,
        children: [
          const HomeView(),
          const ProductsView(),
          const CartView(),
          const ProfileView(),
        ],
      ),
    );
  }
}
