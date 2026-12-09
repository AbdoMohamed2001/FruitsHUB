import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/utils/app_theme.dart';
import '../../../../../core/utils/text_styles.dart';
import '../../../../../generated/l10n.dart';
import '../../../domain/entities/category_entity.dart';
import '../../cubits/category_products_cubit/category_products_cubit.dart';

/// Horizontal list of category chips. The selected chip is a filled pill.
class CategoryChipsList extends StatelessWidget {
  const CategoryChipsList({super.key});

  @override
  Widget build(BuildContext context) {
    // Category labels read S.current; depending on S here rebuilds the
    // chips when the app language changes.
    S.of(context);
    final selected = context.select(
      (CategoryProductsCubit cubit) => cubit.state.selected,
    );
    return SizedBox(
      height: 38,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: CategoryEntity.values.length,
        separatorBuilder: (_, __) => const SizedBox(width: 6),
        itemBuilder: (context, index) {
          final category = CategoryEntity.values[index];
          return _CategoryChip(
            label: category.label,
            isSelected: category == selected,
            onTap: () => context.read<CategoryProductsCubit>().select(category),
          );
        },
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected ? colors.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyles.textStyle13SemiBold.copyWith(
            color: isSelected ? colors.onPrimary : colors.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}
