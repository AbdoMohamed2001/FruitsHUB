part of 'checkout_cubit.dart';

/// The 4 checkout steps, in order.
enum CheckoutStep { shipping, address, payment, review }

class CheckoutState {
  const CheckoutState({
    this.step = CheckoutStep.shipping,
    this.paymentType = PaymentType.cashOnDelivery,
    this.address,
    this.saveAddress = true,
    this.brand = CardBrand.visa,
    this.card,
    this.isPlacing = false,
    this.error,
    this.placedOrder,
  });

  final CheckoutStep step;
  final PaymentType paymentType;
  final ShippingAddressEntity? address;
  final bool saveAddress;
  final CardBrand brand;
  final PaymentCardEntity? card;
  final bool isPlacing;
  final String? error;

  /// Set once the order is saved; the UI then opens the success screen.
  final OrderEntity? placedOrder;

  bool get isCashOnDelivery => paymentType == PaymentType.cashOnDelivery;

  /// What the order and the review step show as the payment method.
  String get paymentLabel =>
      isCashOnDelivery ? S.current.cashOnDelivery : (card?.masked ?? '');

  CheckoutState copyWith({
    CheckoutStep? step,
    PaymentType? paymentType,
    ShippingAddressEntity? address,
    bool? saveAddress,
    CardBrand? brand,
    PaymentCardEntity? card,
    bool? isPlacing,
    String? error,
    OrderEntity? placedOrder,
  }) =>
      CheckoutState(
        step: step ?? this.step,
        paymentType: paymentType ?? this.paymentType,
        address: address ?? this.address,
        saveAddress: saveAddress ?? this.saveAddress,
        brand: brand ?? this.brand,
        card: card ?? this.card,
        isPlacing: isPlacing ?? this.isPlacing,
        // Errors are one-off: cleared unless a new one is given.
        error: error,
        placedOrder: placedOrder ?? this.placedOrder,
      );
}
