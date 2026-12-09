import 'package:flutter/material.dart';

import '../app_theme.dart';

class DefaultIcon extends StatelessWidget {
  const DefaultIcon({
    super.key,
    required this.icon,
    this.radius = 22,
    this.onTap,
  });
  final Widget icon;
  final double? radius;
  final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: radius,
      backgroundColor: context.colors.surface,
      child: GestureDetector(
        onTap: onTap,
        child: icon,
      ),
    );
  }
}
