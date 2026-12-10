import 'package:flutter/material.dart';

import '../../../../../core/utils/text_styles.dart';
import '../../../../../generated/l10n.dart';
import '../../cubits/checkout_cubit/checkout_cubit.dart';
import 'order_summary_card.dart';
import 'review_info_card.dart';

/// Step 4: summary, payment method and address, each with Edit.
class ReviewStep extends StatelessWidget {
  const ReviewStep({
    super.key,
    required this.state,
    required this.itemsCount,
    required this.total,
    required this.onEdit,
  });

  final CheckoutState state;
  final int itemsCount;
  final num total;
  final ValueChanged<CheckoutStep> onEdit;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final address = state.address;
    return ListView(
      padding: const EdgeInsets.only(top: 8, bottom: 16),
      children: [
        OrderSummaryCard(itemsCount: itemsCount, total: total),
        const SizedBox(height: 18),
        Text(s.pleaseConfirmOrder, style: TextStyles.title),
        const SizedBox(height: 10),
        ReviewInfoCard(
          title: s.paymentMethod,
          icon: state.isCashOnDelivery
              ? Icons.payments_outlined
              : Icons.credit_card_rounded,
          value: state.paymentLabel,
          // Cash on delivery is chosen on the Shipping step.
          onEdit: () => onEdit(state.isCashOnDelivery
              ? CheckoutStep.shipping
              : CheckoutStep.payment),
        ),
        const SizedBox(height: 12),
        ReviewInfoCard(
          title: s.shippingAddress,
          icon: Icons.location_on_outlined,
          value: address == null
              ? ''
              : '${address.fullName} · ${address.phone}\n${address.oneLine}',
          onEdit: () => onEdit(CheckoutStep.address),
        ),
      ],
    );
  }
}
