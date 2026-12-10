import 'card_brand.dart';

/// What the app keeps about the card: brand, holder and the last 4 digits.
/// The full card number and CVV are never stored or sent anywhere.
class PaymentCardEntity {
  final CardBrand brand;
  final String holderName;
  final String last4;

  const PaymentCardEntity({
    required this.brand,
    required this.holderName,
    required this.last4,
  });

  /// e.g. "VISA •••• 6522"
  String get masked => '${brand.label} •••• $last4';
}
