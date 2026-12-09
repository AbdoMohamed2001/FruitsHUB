import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruits_app/core/utils/functions/format_price.dart';
import 'package:fruits_app/generated/l10n.dart';
import 'package:fruits_app/core/utils/app_theme.dart';
import 'package:fruits_app/core/utils/text_styles.dart';
import 'package:fruits_app/core/utils/widgets/custom_button.dart';
import 'package:fruits_app/features/home/presentation/cubits/cart_cubit/cart_cubit.dart';
import 'product_cart_list_view.dart';

class CartViewBody extends StatelessWidget {
  const CartViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Column(
          children: [
            AppBar(
              title: Text(
                S.of(context).cart,
                style: TextStyles.textStyle19Bold,
              ),
              centerTitle: true,
              automaticallyImplyLeading: false,
            ),
            Container(
              height: 41,
              width: double.infinity,
              margin: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: context.colors.surface,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(
                child: Text(
                  S.of(context).cartItemsCount(
                      context.watch<CartCubit>().cartEntity.cartItems.length),
                  style: TextStyles.textStyle13SemiBold,
                ),
              ),
            ),
            SizedBox(height: 16),
            CartViewListView(
              cartItems: context.watch<CartCubit>().cartEntity.cartItems,
            ),
          ],
        ),
        Positioned(
          bottom: 16,
          left: 0,
          right: 0,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Visibility(
              visible:
                  context.watch<CartCubit>().cartEntity.calcTotalPrice() > 0,
              child: CustomButton(
                onPressed: () => Navigator.pushNamed(context, '/check_out'),
                text: S.of(context).payTotal(formatPrice(
                    context.watch<CartCubit>().cartEntity.calcTotalPrice())),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
