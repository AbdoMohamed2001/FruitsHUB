import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruits_app/core/utils/functions/build_error_bar.dart';
import 'package:fruits_app/core/utils/functions/getCachedUserData.dart';
import 'package:fruits_app/features/home/presentation/cubits/profile_cubit/profile_cubit.dart';
import 'package:fruits_app/generated/l10n.dart';

import '../../../../../../core/utils/text_styles.dart';
import 'change_password_fields.dart';
import 'editable_profile_avatar.dart';
import 'personal_info_fields.dart';
import 'save_changes_button.dart';

class PersonalUserDataViewBody extends StatefulWidget {
  const PersonalUserDataViewBody({super.key});

  @override
  State<PersonalUserDataViewBody> createState() =>
      _PersonalUserDataViewBodyState();
}

class _PersonalUserDataViewBodyState extends State<PersonalUserDataViewBody> {
  String? userName, email, currentPassword, newPassword, confirmPassword;
  bool _isSaving = false;

  bool get _wantsPasswordChange =>
      (currentPassword?.isNotEmpty ?? false) ||
      (newPassword?.isNotEmpty ?? false) ||
      (confirmPassword?.isNotEmpty ?? false);

  Future<void> _save() async {
    FocusScope.of(context).unfocus();
    final cachedData = getCachedUserData();
    var somethingChanged = false;

    setState(() => _isSaving = true);
    try {
      if (userName != null &&
          userName!.isNotEmpty &&
          userName != cachedData.name) {
        context
            .read<ProfileCubit>()
            .updateUserName(userId: cachedData.id, name: userName!);
        somethingChanged = true;
      }

      if (email != null && email!.isNotEmpty && email != cachedData.email) {
        context
            .read<ProfileCubit>()
            .updateEmail(userId: cachedData.id, email: email!);
        somethingChanged = true;
      }

      if (_wantsPasswordChange) {
        if ((currentPassword?.isEmpty ?? true) ||
            (newPassword?.isEmpty ?? true) ||
            newPassword != confirmPassword) {
          showSnackBar(context, S.of(context).passwordsDoNotMatch,
              type: AppSnackBarType.error);
          return;
        }
        try {
          final user = FirebaseAuth.instance.currentUser!;
          final credential = EmailAuthProvider.credential(
            email: user.email!,
            password: currentPassword!,
          );
          await user.reauthenticateWithCredential(credential);
          await user.updatePassword(newPassword!);
          somethingChanged = true;
        } catch (e) {
          log(e.toString());
          if (!mounted) return;
          showSnackBar(context, S.of(context).currentPasswordIncorrect,
              type: AppSnackBarType.error);
          return;
        }
      }

      if (!mounted) return;
      if (!somethingChanged) {
        showSnackBar(context, S.of(context).noChangesMade);
      } else {
        showSnackBar(context, S.of(context).changesSaved,
            type: AppSnackBarType.success);
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: ListView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
            children: [
              const EditableProfileAvatar(),
              const SizedBox(height: 24),
              Text(S.of(context).personalInformation,
                  style: TextStyles.textStyle16Bold),
              const SizedBox(height: 12),
              PersonalInfoFields(
                onNameChanged: (value) => userName = value?.trim(),
                onEmailChanged: (value) => email = value?.trim(),
              ),
              const SizedBox(height: 28),
              Text(S.of(context).changePassword,
                  style: TextStyles.textStyle16Bold),
              const SizedBox(height: 12),
              ChangePasswordFields(
                onCurrentChanged: (value) => currentPassword = value,
                onNewChanged: (value) => newPassword = value,
                onConfirmChanged: (value) => confirmPassword = value,
              ),
            ],
          ),
        ),
        SaveChangesButton(isLoading: _isSaving, onPressed: _save),
      ],
    );
  }
}
