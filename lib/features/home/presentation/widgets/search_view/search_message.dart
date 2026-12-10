import 'package:flutter/material.dart';

import '../../../../../core/utils/app_theme.dart';
import '../../../../../core/utils/text_styles.dart';
import 'search_illustration.dart';

/// Illustration + title + subtitle (start searching / no results / error).
class SearchMessage extends StatelessWidget {
  const SearchMessage({
    super.key,
    required this.title,
    this.subtitle,
    this.showCross = false,
  });

  final String title;
  final String? subtitle;
  final bool showCross;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(32, 40, 32, 24),
      child: Column(
        children: [
          SearchIllustration(showCross: showCross),
          const SizedBox(height: 28),
          Text(title, textAlign: TextAlign.center, style: TextStyles.headline),
          if (subtitle != null) ...[
            const SizedBox(height: 8),
            Text(
              subtitle!,
              textAlign: TextAlign.center,
              style: TextStyles.body.copyWith(
                  color: context.colors.onSurfaceVariant, height: 1.6),
            ),
          ],
        ],
      ),
    );
  }
}
