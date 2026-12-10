import 'package:flutter/material.dart';

import '../../../../core/utils/text_styles.dart';
import '../../../../generated/l10n.dart';
import '../../../orders/domain/entities/order_entity.dart';
import '../widgets/success/order_success_body.dart';

/// Shown after the order is saved. Back goes home (not into checkout).
class OrderSuccessView extends StatelessWidget {
  const OrderSuccessView({super.key, required this.order});

  final OrderEntity order;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: Text(S.of(context).payment, style: TextStyles.headline),
      ),
      body: OrderSuccessBody(order: order),
    );
  }
}
