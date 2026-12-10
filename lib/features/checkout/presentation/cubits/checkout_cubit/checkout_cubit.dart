import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../generated/l10n.dart';
import '../../../../home/domain/entities/cart_entity.dart';
import '../../../../orders/domain/entities/order_entity.dart';
import '../../../../orders/domain/repos/orders_repo.dart';
import '../../../data/saved_address_storage.dart';
import '../../../domain/entities/card_brand.dart';
import '../../../domain/entities/payment_card_entity.dart';
import '../../../domain/entities/payment_type.dart';
import '../../../domain/entities/shipping_address_entity.dart';

part 'checkout_state.dart';

/// Drives the checkout steps and places the order.
/// Cash on delivery skips the Payment step.
class CheckoutCubit extends Cubit<CheckoutState> {
  CheckoutCubit(this.ordersRepo)
      : super(CheckoutState(address: SavedAddressStorage.read()));

  final OrdersRepo ordersRepo;

  // ── Shipping ───────────────────────────────────────────────────────────
  void selectPaymentType(PaymentType type) =>
      emit(state.copyWith(paymentType: type));

  // ── Address ────────────────────────────────────────────────────────────
  void toggleSaveAddress(bool value) =>
      emit(state.copyWith(saveAddress: value));

  Future<void> submitAddress(ShippingAddressEntity address) async {
    if (state.saveAddress) {
      await SavedAddressStorage.save(address);
    } else {
      await SavedAddressStorage.clear();
    }
    emit(state.copyWith(address: address));
    next();
  }

  // ── Payment ────────────────────────────────────────────────────────────
  void selectBrand(CardBrand brand) => emit(state.copyWith(brand: brand));

  void submitCard(PaymentCardEntity card) {
    emit(state.copyWith(card: card));
    next();
  }

  // ── Navigation ─────────────────────────────────────────────────────────
  void next() {
    final nextStep = switch (state.step) {
      CheckoutStep.shipping => CheckoutStep.address,
      CheckoutStep.address =>
        state.isCashOnDelivery ? CheckoutStep.review : CheckoutStep.payment,
      CheckoutStep.payment => CheckoutStep.review,
      CheckoutStep.review => CheckoutStep.review,
    };
    emit(state.copyWith(step: nextStep));
  }

  /// Goes one step back. Returns false on the first step (leave checkout).
  bool back() {
    final previous = switch (state.step) {
      CheckoutStep.shipping => null,
      CheckoutStep.address => CheckoutStep.shipping,
      CheckoutStep.payment => CheckoutStep.address,
      CheckoutStep.review =>
        state.isCashOnDelivery ? CheckoutStep.address : CheckoutStep.payment,
    };
    if (previous == null) return false;
    emit(state.copyWith(step: previous));
    return true;
  }

  /// "Edit" on the review step.
  void goTo(CheckoutStep step) => emit(state.copyWith(step: step));

  // ── Place order ────────────────────────────────────────────────────────
  Future<void> placeOrder(CartEntity cart) async {
    final address = state.address;
    if (cart.cartItems.isEmpty || address == null) return;
    emit(state.copyWith(isPlacing: true));

    final order = OrderEntity.fromCart(
      orderId: ordersRepo.newOrderId(),
      cart: cart,
      shippingAddress: address.forOrder,
      paymentMethod: state.paymentLabel,
    );
    final result = await ordersRepo.addOrder(order);
    if (isClosed) return;
    result.fold(
      (failure) =>
          emit(state.copyWith(isPlacing: false, error: failure.message)),
      (_) => emit(state.copyWith(isPlacing: false, placedOrder: order)),
    );
  }
}
