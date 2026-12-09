import 'package:flutter/material.dart';

import '../../../../../../core/repos/products_repos/product_repo.dart';
import '../../../../../../core/services/firebase_auth_services.dart';
import '../../../../../../core/services/get_it_services_locator.dart';
import '../../../../../../core/utils/app_colors.dart';
import '../../../../../../core/utils/text_styles.dart';
import '../../../../../../generated/l10n.dart';
import 'logout_confirm_dialog.dart';

/// Asks for confirmation, signs out and returns to the login screen.
class LogoutButton extends StatelessWidget {
  const LogoutButton({super.key});

  Future<void> _logout(BuildContext context) async {
    final confirmed = await showLogoutConfirmDialog(context);
    if (!confirmed || !context.mounted) return;
    await getIt<FirebaseAuthService>().signOut();
    getIt<ProductRepo>().clearCache();
    if (!context.mounted) return;
    Navigator.of(context, rootNavigator: true)
        .pushNamedAndRemoveUntil('/login', (route) => false);
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      child: OutlinedButton.icon(
        onPressed: () => _logout(context),
        icon: const Icon(Icons.logout_rounded, size: 20),
        label: Text(S.of(context).logout, style: TextStyles.textStyle13Bold),
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.sale,
          side: BorderSide(color: AppColors.sale.withValues(alpha: 0.5)),
          shape: const StadiumBorder(),
        ),
      ),
    );
  }
}
