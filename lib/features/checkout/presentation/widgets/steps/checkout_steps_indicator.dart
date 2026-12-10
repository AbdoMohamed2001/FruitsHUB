import 'package:flutter/material.dart';

import '../../../../../generated/l10n.dart';
import '../../cubits/checkout_cubit/checkout_cubit.dart';
import 'checkout_step_item.dart';

/// Shipping · Address · Payment · Review. With cash on delivery the Payment
/// step is shown as done once the address is entered (it's skipped).
class CheckoutStepsIndicator extends StatelessWidget {
  const CheckoutStepsIndicator({
    super.key,
    required this.current,
    required this.skipPayment,
  });

  final CheckoutStep current;
  final bool skipPayment;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final labels = {
      CheckoutStep.shipping: s.shipping,
      CheckoutStep.address: s.address,
      CheckoutStep.payment: s.payment,
      CheckoutStep.review: s.review,
    };
    return Row(
      children: [
        for (final step in CheckoutStep.values)
          Expanded(
            child: CheckoutStepItem(
              number: step.index + 1,
              label: labels[step]!,
              isCurrent: step == current,
              isDone: step.index < current.index ||
                  (step == CheckoutStep.payment &&
                      skipPayment &&
                      current == CheckoutStep.review),
            ),
          ),
      ],
    );
  }
}
