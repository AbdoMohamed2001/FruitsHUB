import 'package:flutter/material.dart';

import '../../../../../../core/utils/widgets/user_photo_avatar.dart';

/// User photo on the profile header card (no edit badge here; the photo is
/// changed from the personal data screen).
class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({super.key, this.radius = 32});

  final double radius;

  @override
  Widget build(BuildContext context) => UserPhotoAvatar(radius: radius);
}
