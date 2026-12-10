import 'package:flutter/material.dart';

import '../../../../../core/utils/app_theme.dart';
import '../../../../../core/utils/text_styles.dart';
import '../../../../../generated/l10n.dart';

/// "Save address" toggle under the address form.
class SaveAddressSwitch extends StatelessWidget {
  const SaveAddressSwitch({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Row(
      children: [
        Switch.adaptive(
          value: value,
          onChanged: onChanged,
          thumbColor: WidgetStatePropertyAll(colors.surface),
          trackColor: WidgetStateProperty.resolveWith((states) =>
              states.contains(WidgetState.selected)
                  ? colors.primary
                  : colors.outline),
        ),
        const SizedBox(width: 8),
        Text(S.of(context).saveAddress,
            style: TextStyles.body.copyWith(color: colors.onSurfaceVariant)),
      ],
    );
  }
}
