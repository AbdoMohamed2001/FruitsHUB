import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/services/get_it_services_locator.dart';
import '../../../../core/utils/widgets/custom_app_bar.dart';
import '../../../../generated/l10n.dart';
import '../../domain/entities/order_entity.dart';
import '../../domain/repos/orders_repo.dart';
import '../cubits/order_tracking_cubit/order_tracking_cubit.dart';
import '../widgets/order_tracking_view_body.dart';

/// Live order tracking: summary card + status timeline.
class OrderTrackingView extends StatelessWidget {
  const OrderTrackingView({super.key, required this.order});

  final OrderEntity order;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => OrderTrackingCubit(getIt<OrdersRepo>(), order),
      child: Scaffold(
        appBar: CustomAppBar(title: S.of(context).orderTracking),
        body: const OrderTrackingViewBody(),
      ),
    );
  }
}
