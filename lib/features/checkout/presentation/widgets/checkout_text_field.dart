import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/utils/app_theme.dart';
import '../../../../core/utils/text_styles.dart';
import '../../../../generated/l10n.dart';

/// Text field for the checkout forms. Look comes from the theme;
/// required by default, with an optional extra [validator].
class CheckoutTextField extends StatelessWidget {
  const CheckoutTextField({
    super.key,
    required this.controller,
    required this.hint,
    this.isRequired = true,
    this.validator,
    this.keyboardType = TextInputType.text,
    this.inputFormatters,
    this.textInputAction = TextInputAction.next,
    this.prefixIcon,
  });

  final TextEditingController controller;
  final String hint;
  final bool isRequired;
  final String? Function(String value)? validator;
  final TextInputType keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final TextInputAction textInputAction;
  final IconData? prefixIcon;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      inputFormatters: inputFormatters,
      textInputAction: textInputAction,
      style: TextStyles.bodyStrong
          .copyWith(fontSize: 14, color: context.colors.onSurface),
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: prefixIcon == null ? null : Icon(prefixIcon, size: 20),
      ),
      validator: (raw) {
        final value = raw?.trim() ?? '';
        if (value.isEmpty) {
          return isRequired ? S.of(context).fieldRequired : null;
        }
        return validator?.call(value);
      },
    );
  }
}
