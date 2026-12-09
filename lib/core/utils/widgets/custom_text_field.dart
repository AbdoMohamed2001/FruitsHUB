import 'package:flutter/material.dart';
import 'package:fruits_app/core/utils/text_styles.dart';
import 'package:fruits_app/generated/l10n.dart';

import '../app_theme.dart';

/// App text field. The look comes from the theme (`inputDecorationTheme`).
class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    this.hintText,
    this.labelText,
    this.initialValue,
    this.textInputType = TextInputType.text,
    this.onSaved,
    this.onChanged,
    this.suffixIcon,
    this.prefixIcon,
    this.isRequired = true,
    this.enabled = true,
  });

  final String? hintText;
  final String? labelText;
  final String? initialValue;
  final TextInputType textInputType;
  final void Function(String?)? onSaved;
  final void Function(String?)? onChanged;
  final Widget? suffixIcon;
  final IconData? prefixIcon;
  final bool isRequired;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      initialValue: initialValue,
      enabled: enabled,
      onSaved: onSaved,
      onChanged: onChanged,
      validator: (value) {
        if (isRequired && (value == null || value.trim().isEmpty)) {
          return S.of(context).fieldRequired;
        }
        return null;
      },
      style: TextStyles.textStyle16SemiBold
          .copyWith(color: context.colors.onSurface),
      keyboardType: textInputType,
      decoration: InputDecoration(
        hintText: hintText,
        labelText: labelText,
        prefixIcon: prefixIcon == null ? null : Icon(prefixIcon, size: 20),
        suffixIcon: suffixIcon,
      ),
    );
  }
}
