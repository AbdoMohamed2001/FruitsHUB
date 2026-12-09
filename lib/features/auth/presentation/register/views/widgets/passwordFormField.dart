import 'package:flutter/material.dart';
import 'package:fruits_app/generated/l10n.dart';

import '../../../../../../core/utils/app_theme.dart';
import '../../../../../../core/utils/text_styles.dart';

/// Password field with a show/hide eye. The look comes from the theme.
class PasswordFormField extends StatefulWidget {
  const PasswordFormField({
    super.key,
    required this.hintText,
    required this.textInputType,
    required this.containsSuffix,
    this.onSaved,
    this.onChanged,
    this.isRequired = true,
  });

  final String hintText;
  final TextInputType textInputType;
  final bool containsSuffix;
  final void Function(String?)? onSaved;
  final void Function(String?)? onChanged;
  final bool isRequired;

  @override
  State<PasswordFormField> createState() => _PasswordFormFieldState();
}

class _PasswordFormFieldState extends State<PasswordFormField> {
  bool isObscure = true;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onSaved: widget.onSaved,
      onChanged: widget.onChanged,
      validator: (value) {
        if (widget.isRequired && (value == null || value.isEmpty)) {
          return S.of(context).fieldRequired;
        }
        return null;
      },
      style: TextStyles.textStyle16SemiBold
          .copyWith(color: context.colors.onSurface),
      keyboardType: widget.textInputType,
      obscureText: isObscure,
      obscuringCharacter: '●',
      decoration: InputDecoration(
        hintText: widget.hintText,
        prefixIcon: const Icon(Icons.lock_outline_rounded, size: 20),
        suffixIcon: widget.containsSuffix
            ? IconButton(
                onPressed: () => setState(() => isObscure = !isObscure),
                icon: Icon(
                  isObscure
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                  size: 20,
                ),
              )
            : null,
      ),
    );
  }
}
