import 'package:flutter/material.dart';

import '../../../../../../core/utils/app_colors.dart';
import '../../../../../../core/utils/functions/getCachedUserData.dart';
import '../../../../../../core/utils/text_styles.dart';
import '../../../../../../generated/l10n.dart';

/// A bank-card style preview in the brand colours (placeholder data).
class PaymentCardPreview extends StatelessWidget {
  const PaymentCardPreview({super.key});

  @override
  Widget build(BuildContext context) {
    const white = Colors.white;
    return AspectRatio(
      aspectRatio: 1.7,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.ink, Color(0xff2C2340), AppColors.violet],
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.violet.withValues(alpha: 0.25),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Directionality(
          // Card numbers always read left-to-right.
          textDirection: TextDirection.ltr,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.contactless_outlined, color: white),
                  const Spacer(),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: white.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      S.of(context).defaultLabel,
                      style:
                          TextStyles.textStyle11SemiBold.copyWith(color: white),
                    ),
                  ),
                ],
              ),
              const Spacer(),
              Text(
                '••••  ••••  ••••  4821',
                style: TextStyles.textStyle19Bold
                    .copyWith(color: white, letterSpacing: 1.5),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      getCachedUserData().name.toUpperCase(),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyles.textStyle13SemiBold
                          .copyWith(color: white.withValues(alpha: 0.85)),
                    ),
                  ),
                  Text(
                    '08/29',
                    style: TextStyles.textStyle13SemiBold
                        .copyWith(color: white.withValues(alpha: 0.85)),
                  ),
                  const SizedBox(width: 14),
                  const _CardBrandMark(),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Two overlapping circles, like a card network logo.
class _CardBrandMark extends StatelessWidget {
  const _CardBrandMark();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 38,
      height: 24,
      child: Stack(
        children: [
          Positioned(
            left: 0,
            child: CircleAvatar(
              radius: 12,
              backgroundColor: Colors.white.withValues(alpha: 0.85),
            ),
          ),
          Positioned(
            right: 0,
            child: CircleAvatar(
              radius: 12,
              backgroundColor: AppColors.violetLight.withValues(alpha: 0.85),
            ),
          ),
        ],
      ),
    );
  }
}
