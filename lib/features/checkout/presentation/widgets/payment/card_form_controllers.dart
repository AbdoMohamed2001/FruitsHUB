import 'package:flutter/material.dart';

import '../../../domain/entities/card_brand.dart';
import '../../../domain/entities/payment_card_entity.dart';

/// Text controllers of the card form. Only brand, holder and last 4 digits
/// leave this class (see [toEntity]); number and CVV stay in memory only.
class CardFormControllers {
  final holderName = TextEditingController();
  final number = TextEditingController();
  final expiry = TextEditingController();
  final cvv = TextEditingController();

  PaymentCardEntity toEntity(CardBrand brand) {
    final digits = number.text.replaceAll(RegExp(r'\D'), '');
    return PaymentCardEntity(
      brand: brand,
      holderName: holderName.text.trim(),
      last4: digits.length >= 4 ? digits.substring(digits.length - 4) : digits,
    );
  }

  void dispose() {
    for (final c in [holderName, number, expiry, cvv]) {
      c.dispose();
    }
  }
}
