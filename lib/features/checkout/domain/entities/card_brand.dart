import 'package:flutter/material.dart';

/// Online payment options shown on the Payment step.
enum CardBrand {
  visa,
  mastercard,
  paypal,
  applePay;

  String get label => switch (this) {
        visa => 'VISA',
        mastercard => 'Mastercard',
        paypal => 'PayPal',
        applePay => 'Apple Pay',
      };

  /// Brand colour for the small logo tile.
  Color get color => switch (this) {
        visa => const Color(0xff1A1F71),
        mastercard => const Color(0xffEB001B),
        paypal => const Color(0xff003087),
        applePay => const Color(0xff111111),
      };

  /// Card brands use the card form; the others aren't available yet.
  bool get usesCardForm => this == visa || this == mastercard;
}
