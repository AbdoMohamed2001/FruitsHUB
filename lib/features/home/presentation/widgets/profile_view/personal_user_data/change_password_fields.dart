import 'package:flutter/material.dart';
import 'package:fruits_app/features/auth/presentation/register/views/widgets/passwordFormField.dart';
import 'package:fruits_app/generated/l10n.dart';

/// Current / new / confirm password fields (all optional).
class ChangePasswordFields extends StatelessWidget {
  const ChangePasswordFields({
    super.key,
    required this.onCurrentChanged,
    required this.onNewChanged,
    required this.onConfirmChanged,
  });

  final void Function(String?) onCurrentChanged;
  final void Function(String?) onNewChanged;
  final void Function(String?) onConfirmChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        PasswordFormField(
          hintText: S.of(context).currentPassword,
          textInputType: TextInputType.visiblePassword,
          containsSuffix: true,
          isRequired: false,
          onChanged: onCurrentChanged,
        ),
        const SizedBox(height: 12),
        PasswordFormField(
          hintText: S.of(context).newPasswordHint,
          textInputType: TextInputType.visiblePassword,
          containsSuffix: true,
          isRequired: false,
          onChanged: onNewChanged,
        ),
        const SizedBox(height: 12),
        PasswordFormField(
          hintText: S.of(context).confirmNewPassword,
          textInputType: TextInputType.visiblePassword,
          containsSuffix: true,
          isRequired: false,
          onChanged: onConfirmChanged,
        ),
      ],
    );
  }
}
