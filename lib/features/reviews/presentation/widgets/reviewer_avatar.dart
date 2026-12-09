import 'package:flutter/material.dart';

import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/text_styles.dart';

/// Round avatar with the reviewer's initials on a brand-tinted background.
class ReviewerAvatar extends StatelessWidget {
  const ReviewerAvatar({super.key, required this.name, this.radius = 20});

  final String name;
  final double radius;

  String get _initials {
    final parts = name.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty);
    if (parts.isEmpty) return '?';
    return parts.take(2).map((p) => p.characters.first.toUpperCase()).join();
  }

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: radius,
      backgroundColor: AppColors.violet.withValues(alpha: 0.12),
      child: Text(
        _initials,
        style: TextStyles.textStyle13Bold.copyWith(color: AppColors.violet),
      ),
    );
  }
}
