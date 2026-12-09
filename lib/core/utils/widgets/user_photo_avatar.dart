import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../generated/assets.dart';
import '../../cubits/profile_photo_cubit/profile_photo_cubit.dart';
import '../../services/get_it_services_locator.dart';
import '../app_theme.dart';

/// Circle avatar with the user's saved photo (or the default avatar),
/// inside a thin ring in the brand accent. Updates everywhere at once
/// when the photo changes.
class UserPhotoAvatar extends StatelessWidget {
  const UserPhotoAvatar({super.key, this.radius = 21, this.ringWidth = 1.5});

  final double radius;
  final double ringWidth;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return BlocBuilder<ProfilePhotoCubit, String?>(
      bloc: getIt<ProfilePhotoCubit>(),
      builder: (context, path) {
        final ImageProvider image = path != null
            ? FileImage(File(path))
            : const AssetImage(Assets.imagesAvatar);
        return Container(
          padding: EdgeInsets.all(ringWidth + 1),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: colors.secondary, width: ringWidth),
          ),
          child: CircleAvatar(
            radius: radius,
            backgroundColor: colors.surfaceContainerHighest,
            backgroundImage: image,
          ),
        );
      },
    );
  }
}
