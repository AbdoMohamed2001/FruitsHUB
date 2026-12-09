import 'package:flutter/material.dart';
import 'package:fruits_app/core/utils/functions/getCachedUserData.dart';
import 'package:fruits_app/core/utils/widgets/custom_text_field.dart';
import 'package:fruits_app/generated/l10n.dart';

/// Name and email fields, pre-filled with the current values.
class PersonalInfoFields extends StatelessWidget {
  const PersonalInfoFields({
    super.key,
    required this.onNameChanged,
    required this.onEmailChanged,
  });

  final void Function(String?) onNameChanged;
  final void Function(String?) onEmailChanged;

  @override
  Widget build(BuildContext context) {
    final user = getCachedUserData();
    return Column(
      children: [
        CustomTextField(
          labelText: S.of(context).fullName,
          initialValue: user.name,
          prefixIcon: Icons.person_outline_rounded,
          onChanged: onNameChanged,
          isRequired: false,
        ),
        const SizedBox(height: 12),
        CustomTextField(
          labelText: S.of(context).email,
          initialValue: user.email,
          prefixIcon: Icons.mail_outline_rounded,
          textInputType: TextInputType.emailAddress,
          onChanged: onEmailChanged,
          isRequired: false,
        ),
      ],
    );
  }
}
