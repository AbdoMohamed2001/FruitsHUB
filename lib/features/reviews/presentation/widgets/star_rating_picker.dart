import 'package:flutter/material.dart';

import 'review_stars.dart';

/// Five large tappable stars for choosing a 1–5 rating.
class StarRatingPicker extends StatelessWidget {
  const StarRatingPicker({
    super.key,
    required this.rating,
    required this.onChanged,
  });

  final int rating;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final empty = Theme.of(context).colorScheme.outlineVariant;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(5, (i) {
        final star = i + 1;
        final selected = star <= rating;
        return GestureDetector(
          onTap: () => onChanged(star),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: AnimatedScale(
              scale: selected ? 1.1 : 1,
              duration: const Duration(milliseconds: 150),
              child: Icon(
                Icons.star_rounded,
                size: 42,
                color: selected ? ReviewStars.starColor : empty,
              ),
            ),
          ),
        );
      }),
    );
  }
}
