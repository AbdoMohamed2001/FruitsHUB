import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/utils/app_theme.dart';
import '../../../../../generated/l10n.dart';
import '../../cubits/all_products_cubit/all_products_cubit.dart';

/// Spinner while a page loads, a retry button after an error, and bottom
/// spacing once everything is loaded.
class AllProductsFooter extends StatelessWidget {
  const AllProductsFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AllProductsCubit, AllProductsState>(
      builder: (context, state) {
        Widget child = const SizedBox.shrink();
        if (state.isLoading) {
          child = SizedBox(
            width: 26,
            height: 26,
            child: CircularProgressIndicator(
                strokeWidth: 2.5, color: context.colors.primary),
          );
        } else if (state.error != null) {
          child = TextButton.icon(
            onPressed: context.read<AllProductsCubit>().loadMore,
            icon: const Icon(Icons.refresh_rounded),
            label: Text(S.of(context).retry),
          );
        }
        return Padding(
          padding: const EdgeInsets.fromLTRB(0, 16, 0, 32),
          child: Center(child: child),
        );
      },
    );
  }
}
