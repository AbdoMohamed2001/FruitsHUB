import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/services/get_it_services_locator.dart';
import '../../../../core/utils/text_styles.dart';
import '../../../../core/utils/widgets/arrow_back_widget.dart';
import '../../../../generated/l10n.dart';
import '../../../orders/domain/repos/orders_repo.dart';
import '../cubits/checkout_cubit/checkout_cubit.dart';
import '../widgets/check_out_view_body.dart';

/// Checkout: Shipping → Address → (Payment) → Review.
class CheckOutView extends StatelessWidget {
  const CheckOutView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CheckoutCubit(getIt<OrdersRepo>()),
      child: const _CheckoutScaffold(),
    );
  }
}

/// Back (app bar or system) goes to the previous step before leaving.
class _CheckoutScaffold extends StatelessWidget {
  const _CheckoutScaffold();

  void _back(BuildContext context) {
    if (!context.read<CheckoutCubit>().back()) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final step = context.select((CheckoutCubit c) => c.state.step);
    final s = S.of(context);
    final title = switch (step) {
      CheckoutStep.shipping => s.shipping,
      CheckoutStep.address => s.address,
      CheckoutStep.payment => s.payment,
      CheckoutStep.review => s.review,
    };
    return PopScope(
      canPop: step == CheckoutStep.shipping,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _back(context);
      },
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          automaticallyImplyLeading: false,
          leadingWidth: 60,
          leading: Padding(
            padding: const EdgeInsetsDirectional.only(start: 16),
            child: ArrowBackWidget(onTap: () => _back(context)),
          ),
          title: Text(title, style: TextStyles.headline),
        ),
        body: const CheckOutViewBody(),
      ),
    );
  }
}
