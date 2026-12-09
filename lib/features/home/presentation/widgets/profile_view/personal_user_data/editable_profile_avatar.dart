import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../../../core/cubits/profile_photo_cubit/profile_photo_cubit.dart';
import '../../../../../../core/services/get_it_services_locator.dart';
import '../../../../../../core/utils/app_theme.dart';
import '../../../../../../core/utils/functions/build_error_bar.dart';
import '../../../../../../core/utils/widgets/user_photo_avatar.dart';
import '../../../../../../generated/l10n.dart';
import 'change_photo_sheet.dart';

/// Large centred avatar with a camera badge. Tapping either opens the
/// change-photo sheet (gallery / camera / remove).
class EditableProfileAvatar extends StatefulWidget {
  const EditableProfileAvatar({super.key});

  @override
  State<EditableProfileAvatar> createState() => _EditableProfileAvatarState();
}

class _EditableProfileAvatarState extends State<EditableProfileAvatar> {
  bool _busy = false;

  Future<void> _changePhoto() async {
    final cubit = getIt<ProfilePhotoCubit>();
    final action =
        await showChangePhotoSheet(context, hasPhoto: cubit.state != null);
    if (action == null || !mounted) return;

    final s = S.of(context);
    setState(() => _busy = true);
    try {
      final source = sourceFor(action);
      if (source == null) {
        await cubit.remove();
        if (mounted) showSnackBar(context, s.photoRemoved);
      } else if (await cubit.pick(source)) {
        if (mounted) {
          showSnackBar(context, s.photoUpdated, type: AppSnackBarType.success);
        }
      }
    } on PlatformException catch (e) {
      // e.g. camera/photo permission denied.
      if (mounted) {
        showSnackBar(context, e.message ?? s.somethingWentWrong,
            type: AppSnackBarType.error);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Center(
      child: GestureDetector(
        onTap: _busy ? null : _changePhoto,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            const UserPhotoAvatar(radius: 52, ringWidth: 2),
            if (_busy)
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.black.withValues(alpha: 0.35),
                  ),
                  child: const Center(
                    child: CircularProgressIndicator(
                        strokeWidth: 2.5, color: Colors.white),
                  ),
                ),
              ),
            PositionedDirectional(
              bottom: 2,
              end: 2,
              child: Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: colors.primary,
                  shape: BoxShape.circle,
                  border: Border.all(color: colors.surface, width: 3),
                ),
                child: Icon(Icons.photo_camera_outlined,
                    size: 17, color: colors.onPrimary),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
