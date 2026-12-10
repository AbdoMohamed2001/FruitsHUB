import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/constants.dart';
import '../../../../core/utils/functions/build_error_bar.dart';
import '../../../../core/utils/widgets/custom_button.dart';
import '../../../../core/utils/widgets/empty_state_view.dart';
import '../../../../generated/l10n.dart';
import '../../../home/presentation/cubits/cart_cubit/cart_cubit.dart';
import '../cubits/checkout_cubit/checkout_cubit.dart';
import '../views/order_success_view.dart';
import 'address/address_form_controllers.dart';
import 'address/address_step.dart';
import 'payment/card_form_controllers.dart';
import 'payment/payment_step.dart';
import 'review/review_step.dart';
import 'shipping/shipping_step.dart';
import 'steps/checkout_steps_indicator.dart';

/// Steps indicator, the current step, and the bottom action button.
class CheckOutViewBody extends StatefulWidget {
  const CheckOutViewBody({super.key});

  @override
  State<CheckOutViewBody> createState() => _CheckOutViewBodyState();
}

class _CheckOutViewBodyState extends State<CheckOutViewBody> {
  final _addressFormKey = GlobalKey<FormState>();
  final _cardFormKey = GlobalKey<FormState>();
  late final _address =
      AddressFormControllers(context.read<CheckoutCubit>().state.address);
  final _card = CardFormControllers();

  @override
  void dispose() {
    _address.dispose();
    _card.dispose();
    super.dispose();
  }

  void _onAction(CheckoutState state) {
    FocusScope.of(context).unfocus();
    final cubit = context.read<CheckoutCubit>();
    switch (state.step) {
      case CheckoutStep.shipping:
        cubit.next();
      case CheckoutStep.address:
        if (_addressFormKey.currentState!.validate()) {
          cubit.submitAddress(_address.toEntity());
        }
      case CheckoutStep.payment:
        if (!state.brand.usesCardForm) {
          showSnackBar(context, S.of(context).comingSoon);
        } else if (_cardFormKey.currentState!.validate()) {
          cubit.submitCard(_card.toEntity(state.brand));
        }
      case CheckoutStep.review:
        cubit.placeOrder(context.read<CartCubit>().cartEntity);
    }
  }

  String _actionText(CheckoutStep step) => switch (step) {
        CheckoutStep.shipping || CheckoutStep.address => S.of(context).next,
        CheckoutStep.payment => S.of(context).confirmAndContinue,
        CheckoutStep.review => S.of(context).confirmOrder,
      };

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartCubit>().cartEntity;
    return BlocConsumer<CheckoutCubit, CheckoutState>(
      listenWhen: (prev, curr) =>
          curr.error != null || prev.placedOrder != curr.placedOrder,
      listener: (context, state) {
        if (state.error != null) {
          showSnackBar(context, state.error!, type: AppSnackBarType.error);
        }
        final order = state.placedOrder;
        if (order != null) {
          context.read<CartCubit>().clearCart();
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => OrderSuccessView(order: order)),
          );
        }
      },
      builder: (context, state) {
        if (cart.cartItems.isEmpty && state.placedOrder == null) {
          return EmptyStateView(
            icon: Icons.shopping_bag_outlined,
            title: S.of(context).emptyCartCheckout,
          );
        }
        final cubit = context.read<CheckoutCubit>();
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                  kHorizontalPadding, 8, kHorizontalPadding, 16),
              child: CheckoutStepsIndicator(
                current: state.step,
                skipPayment: state.isCashOnDelivery,
              ),
            ),
            Expanded(
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: kHorizontalPadding),
                // IndexedStack keeps what was typed when going back and forth.
                child: IndexedStack(
                  index: state.step.index,
                  children: [
                    ShippingStep(
                      selected: state.paymentType,
                      onSelected: cubit.selectPaymentType,
                    ),
                    AddressStep(
                      formKey: _addressFormKey,
                      controllers: _address,
                      saveAddress: state.saveAddress,
                      onSaveAddressChanged: cubit.toggleSaveAddress,
                    ),
                    PaymentStep(
                      formKey: _cardFormKey,
                      controllers: _card,
                      brand: state.brand,
                      onBrandSelected: cubit.selectBrand,
                    ),
                    ReviewStep(
                      state: state,
                      itemsCount: cart.totalCount.toInt(),
                      total: cart.calcTotalPrice(),
                      onEdit: cubit.goTo,
                    ),
                  ],
                ),
              ),
            ),
            SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                    kHorizontalPadding, 8, kHorizontalPadding, 12),
                child: CustomButton(
                  text: _actionText(state.step),
                  isLoading: state.isPlacing,
                  onPressed: () => _onAction(state),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
