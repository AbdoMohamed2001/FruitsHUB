import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../../../core/utils/app_colors.dart';
import '../../../../../../core/utils/app_theme.dart';
import '../../../../../../core/utils/text_styles.dart';
import '../../../../../../generated/l10n.dart';

/// What the user chose in [showChangePhotoSheet].
enum PhotoAction { gallery, camera, remove }

/// Bottom sheet: choose from gallery, take a photo, or remove the current one.
Future<PhotoAction?> showChangePhotoSheet(
  BuildContext context, {
  required bool hasPhoto,
}) {
  return showModalBottomSheet<PhotoAction>(
    context: context,
    showDragHandle: true,
    backgroundColor: context.colors.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
    ),
    builder: (context) => SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.only(start: 8, bottom: 8),
              child: Text(S.of(context).changePhoto,
                  style: TextStyles.textStyle16Bold),
            ),
            _SheetOption(
              icon: Icons.photo_library_outlined,
              label: S.of(context).chooseFromGallery,
              onTap: () => Navigator.pop(context, PhotoAction.gallery),
            ),
            _SheetOption(
              icon: Icons.photo_camera_outlined,
              label: S.of(context).takePhoto,
              onTap: () => Navigator.pop(context, PhotoAction.camera),
            ),
            if (hasPhoto)
              _SheetOption(
                icon: Icons.delete_outline_rounded,
                label: S.of(context).removePhoto,
                color: AppColors.sale,
                onTap: () => Navigator.pop(context, PhotoAction.remove),
              ),
          ],
        ),
      ),
    ),
  );
}

/// Maps a sheet action to the picker source (null for remove).
ImageSource? sourceFor(PhotoAction action) => switch (action) {
      PhotoAction.gallery => ImageSource.gallery,
      PhotoAction.camera => ImageSource.camera,
      PhotoAction.remove => null,
    };

class _SheetOption extends StatelessWidget {
  const _SheetOption({
    required this.icon,
    required this.label,
    required this.onTap,
    this.color,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tint = color ?? colors.onSurface;
    return ListTile(
      onTap: onTap,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: tint.withValues(alpha: 0.08),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: tint, size: 20),
      ),
      title: Text(label,
          style: TextStyles.textStyle13SemiBold.copyWith(color: tint)),
    );
  }
}
