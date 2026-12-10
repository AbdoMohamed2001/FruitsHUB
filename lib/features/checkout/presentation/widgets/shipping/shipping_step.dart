import 'package:flutter/material.dart';

import '../../../domain/entities/payment_type.dart';
import 'shipping_option_tile.dart';

/// Step 1: cash on delivery or pay online. Delivery price isn't shown.
class ShippingStep extends StatelessWidget {
  const ShippingStep({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  final PaymentType selected;
  final ValueChanged<PaymentType> onSelected;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.only(top: 8),
      children: [
        for (final type in PaymentType.values) ...[
          ShippingOptionTile(
            title: type.title,
            subtitle: type.subtitle,
            icon: type == PaymentType.cashOnDelivery
                ? Icons.payments_outlined
                : Icons.credit_card_rounded,
            isSelected: type == selected,
            onTap: () => onSelected(type),
          ),
          const SizedBox(height: 12),
        ],
      ],
    );
  }
}
