import 'package:flutter/material.dart';
import 'package:fruits_app/generated/l10n.dart';
import 'package:fruits_app/core/utils/widgets/custom_app_bar.dart';
import 'package:fruits_app/features/home/presentation/widgets/profile_view/user_favourite/user_favourite_view_body.dart';

class UserFavouriteView extends StatelessWidget {
  const UserFavouriteView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: S.of(context).favourites),
      body: const SafeArea(child: UserFavouriteViewViewBody()),
    );
  }
}
