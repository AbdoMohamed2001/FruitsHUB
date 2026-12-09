import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../core/utils/widgets/empty_state_view.dart';
import '../../../../../../generated/l10n.dart';
import '../../../../../orders/presentation/cubits/user_orders_cubit/user_orders_cubit.dart';
import 'order_card.dart';
import 'sample_orders_banner.dart';

class UserOrdersViewBody extends StatelessWidget {
  const UserOrdersViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UserOrdersCubit, UserOrdersState>(
      builder: (context, state) {
        return switch (state) {
          UserOrdersLoading() =>
            const Center(child: CircularProgressIndicator()),
          UserOrdersFailure(:final message) => EmptyStateView(
              icon: Icons.wifi_off_rounded,
              title: message,
            ),
          UserOrdersSuccess(:final orders) when orders.isEmpty =>
            EmptyStateView(
              icon: Icons.receipt_long_outlined,
              title: S.of(context).noOrders,
              subtitle: S.of(context).noOrdersHint,
            ),
          UserOrdersSuccess(:final orders, :final isSample) =>
            ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
              itemCount: orders.length + (isSample ? 1 : 0),
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (_, index) {
                if (isSample && index == 0) return const SampleOrdersBanner();
                return OrderCard(order: orders[index - (isSample ? 1 : 0)]);
              },
            ),
        };
      },
    );
  }
}
