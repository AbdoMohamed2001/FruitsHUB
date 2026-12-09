import 'package:flutter/material.dart';
import 'package:fruits_app/core/utils/text_styles.dart';
import 'package:fruits_app/generated/l10n.dart';

import '../app_theme.dart';

/// App form field. The look comes from the theme (`inputDecorationTheme`).
/// With [containsSuffix] it's a password field with a show/hide eye.
class DefaultFormField extends StatefulWidget {
  const DefaultFormField({
    super.key,
    required this.hintText,
    required this.textInputType,
    required this.containsSuffix,
    required this.onSaved,
    this.prefixIcon,
  });

  final String hintText;
  final TextInputType textInputType;
  final bool containsSuffix;
  final void Function(String?)? onSaved;
  final IconData? prefixIcon;

  @override
  State<DefaultFormField> createState() => _DefaultFormFieldState();
}

class _DefaultFormFieldState extends State<DefaultFormField> {
  late bool _obscure = widget.containsSuffix;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onSaved: widget.onSaved,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return S.of(context).fieldRequired;
        }
        return null;
      },
      style: TextStyles.textStyle16SemiBold
          .copyWith(color: context.colors.onSurface),
      keyboardType: widget.textInputType,
      obscureText: _obscure,
      obscuringCharacter: '●',
      decoration: InputDecoration(
        hintText: widget.hintText,
        prefixIcon: widget.prefixIcon == null
            ? null
            : Icon(widget.prefixIcon, size: 20),
        suffixIcon: widget.containsSuffix
            ? IconButton(
                onPressed: () => setState(() => _obscure = !_obscure),
                icon: Icon(
                  _obscure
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
