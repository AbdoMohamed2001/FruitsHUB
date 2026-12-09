import 'package:flutter/material.dart';

import '../../../../../../generated/l10n.dart';
import 'payment_method_tile.dart';

/// Selectable list of payment methods (UI only for now).
class PaymentMethodsList extends StatefulWidget {
  const PaymentMethodsList({super.key});

  @override
  State<PaymentMethodsList> createState() => _PaymentMethodsListState();
}

class _PaymentMethodsListState extends State<PaymentMethodsList> {
  int _selected = 0;

  @override
  Widget build(BuildContext context) {
    final methods = [
      (Icons.credit_card_rounded, S.of(context).creditCard),
      (Icons.account_balance_outlined, S.of(context).onlineBanking),
      (Icons.account_balance_wallet_outlined, S.of(context).eWallet),
      (Icons.payments_outlined, S.of(context).cashOnDelivery),
    ];
    return Column(
      children: [
        for (var i = 0; i < methods.length; i++) ...[
          PaymentMethodTile(
            icon: methods[i].$1,
            title: methods[i].$2,
            selected: i == _selected,
            onTap: () => setState(() => _selected = i),
          ),
          if (i < methods.length - 1) const SizedBox(height: 10),
        ],
      ],
    );
  }
}
