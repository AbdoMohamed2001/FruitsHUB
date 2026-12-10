import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../../core/utils/app_theme.dart';
import '../../../../../core/utils/text_styles.dart';
import '../../../../../generated/l10n.dart';
import '../../../domain/entities/card_brand.dart';
import '../checkout_text_field.dart';
import 'card_brand_selector.dart';
import 'card_form_controllers.dart';
import 'card_input_formatters.dart';

/// Step 3 (online payment only): brand + card details.
/// PayPal / Apple Pay aren't connected yet, so they show a note.
class PaymentStep extends StatelessWidget {
  const PaymentStep({
    super.key,
    required this.formKey,
    required this.controllers,
    required this.brand,
    required this.onBrandSelected,
  });

  final GlobalKey<FormState> formKey;
  final CardFormControllers controllers;
  final CardBrand brand;
  final ValueChanged<CardBrand> onBrandSelected;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final colors = context.colors;
    return Form(
      key: formKey,
      child: ListView(
        padding: const EdgeInsets.only(top: 8, bottom: 16),
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        children: [
          Text(s.choosePaymentMethod, style: TextStyles.title),
          const SizedBox(height: 4),
          Text(s.choosePaymentHint,
              style: TextStyles.body.copyWith(color: colors.onSurfaceVariant)),
          const SizedBox(height: 14),
          CardBrandSelector(selected: brand, onSelected: onBrandSelected),
          const SizedBox(height: 20),
          if (!brand.usesCardForm)
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: colors.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Icon(Icons.info_outline_rounded,
                      color: colors.onSurfaceVariant),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(s.comingSoon,
                        style: TextStyles.body
                            .copyWith(color: colors.onSurfaceVariant)),
                  ),
                ],
              ),
            )
          else ...[
            CheckoutTextField(
              controller: controllers.holderName,
              hint: s.cardHolderName,
              prefixIcon: Icons.person_outline_rounded,
            ),
            const SizedBox(height: 12),
            CheckoutTextField(
              controller: controllers.number,
              hint: s.cardNumber,
              keyboardType: TextInputType.number,
              inputFormatters: [CardNumberFormatter()],
              prefixIcon: Icons.credit_card_rounded,
              validator: (v) =>
                  isValidCardNumber(v) ? null : s.invalidCardNumber,
            ),
            const SizedBox(height: 12),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: CheckoutTextField(
                    controller: controllers.expiry,
                    hint: 'MM/YY',
                    keyboardType: TextInputType.number,
                    inputFormatters: [ExpiryDateFormatter()],
                    validator: (v) => isValidExpiry(v) ? null : s.invalidExpiry,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: CheckoutTextField(
                    controller: controllers.cvv,
                    hint: s.cvv,
                    keyboardType: TextInputType.number,
                    textInputAction: TextInputAction.done,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(4),
                    ],
                    validator: (v) => v.length >= 3 ? null : s.invalidCvv,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
