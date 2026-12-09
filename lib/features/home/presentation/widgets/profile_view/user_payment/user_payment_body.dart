import 'package:flutter/material.dart';
import 'package:fruits_app/generated/l10n.dart';

import '../../../../../../core/utils/functions/build_error_bar.dart';
import '../../../../../../core/utils/text_styles.dart';
import 'payment_card_preview.dart';
import 'payment_methods_list.dart';

/// Payments screen (UI only for now): saved card, payment methods and an
/// "add" button.
class UserPaymentBody extends StatelessWidget {
  const UserPaymentBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
            children: [
              Text(S.of(context).savedCards, style: TextStyles.textStyle16Bold),
              const SizedBox(height: 12),
              const PaymentCardPreview(),
              const SizedBox(height: 24),
              Text(S.of(context).paymentMethods,
                  style: TextStyles.textStyle16Bold),
              const SizedBox(height: 12),
              const PaymentMethodsList(),
            ],
          ),
        ),
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: SizedBox(
              width: double.infinity,
              height: 52,
              child: FilledButton.icon(
                onPressed: () =>
                    showSnackBar(context, S.of(context).featureComingSoon),
                icon: const Icon(Icons.add_card_rounded, size: 20),
                label: Text(
                  S
                      .of(context)
                      .addNewPaymentMethod
                      .replaceFirst('+', '')
                      .trim(),
                  style: TextStyles.textStyle13Bold,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
