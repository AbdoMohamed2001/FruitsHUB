import 'package:flutter/material.dart';

/// Read-only row of 5 stars; supports half stars (e.g. 4.5).
class ReviewStars extends StatelessWidget {
  const ReviewStars({super.key, required this.rating, this.size = 16});

  static const starColor = Color(0xffF5B301);

  final double rating;
  final double size;

  @override
  Widget build(BuildContext context) {
    final empty = Theme.of(context).colorScheme.outlineVariant;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (i) {
        final value = rating - i;
        final icon = value >= 0.75
            ? Icons.star_rounded
            : value >= 0.25
                ? Icons.star_half_rounded
                : Icons.star_rounded;
        return Icon(
          icon,
          size: size,
          color: value >= 0.25 ? starColor : empty,
        );
      }),
    );
  }
}
