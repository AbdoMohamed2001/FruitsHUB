import 'package:flutter/material.dart';

import '../widgets/app_snack_bar.dart';

export '../widgets/app_snack_bar.dart' show AppSnackBarType;

/// Shows the app's styled message. See [AppSnackBar].
void showSnackBar(
  BuildContext context,
  String message, {
  AppSnackBarType type = AppSnackBarType.info,
  IconData? icon,
}) {
  AppSnackBar.show(context, message, type: type, icon: icon);
}
