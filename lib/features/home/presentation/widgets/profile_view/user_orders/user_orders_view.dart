import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruits_app/generated/l10n.dart';
import 'package:fruits_app/core/utils/widgets/custom_app_bar.dart';
import 'package:fruits_app/features/home/presentation/widgets/profile_view/user_orders/user_orders_view_body.dart';

import '../../../../../../core/services/get_it_services_locator.dart';
import '../../../../../orders/domain/repos/orders_repo.dart';
import '../../../../../orders/presentation/cubits/user_orders_cubit/user_orders_cubit.dart';

class UserOrdersView extends StatelessWidget {
  const UserOrdersView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => UserOrdersCubit(getIt<OrdersRepo>())..watchOrders(),
      child: Scaffold(
        appBar: CustomAppBar(title: S.of(context).myOrders),
        body: const SafeArea(child: UserOrdersViewBody()),
      ),
    );
  }
}
