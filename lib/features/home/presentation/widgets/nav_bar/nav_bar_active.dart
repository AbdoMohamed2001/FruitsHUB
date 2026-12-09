import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../core/utils/app_theme.dart';
import '../../../../../core/utils/text_styles.dart';

/// Selected tab: a filled pill with the icon and its label.
class NavBarActiveItem extends StatelessWidget {
  const NavBarActiveItem({super.key, required this.image, required this.text});

  final String image, text;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      height: 44,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: colors.primary,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(
            image,
            width: 18,
            height: 18,
            colorFilter: ColorFilter.mode(colors.onPrimary, BlendMode.srcIn),
          ),
          const SizedBox(width: 6),
          Text(
            text,
            style: TextStyles.textStyle11SemiBold
                .copyWith(color: colors.onPrimary),
          ),
        ],
      ),
    );
  }
}
