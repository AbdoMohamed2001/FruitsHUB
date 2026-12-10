import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:fruits_app/core/services/firebase_auth_services.dart';
import 'package:fruits_app/core/utils/widgets/app_logo.dart';

import '../../../../../core/entities/product_entity.dart';
import '../../../../../core/repos/products_repos/product_repo.dart';
import '../../../../../core/services/get_it_services_locator.dart';
import '../../../../../core/services/shared_prefs_services.dart';
import '../../../../../core/utils/constants.dart';
import '../../../../home/presentation/cubits/categories_cubit/categories_cubit.dart';

/// Startup screen. The native launch screen (same logo, same size and
/// position) stays on top while this prepares the first screen:
/// - logged-in users: home data + the first product images are loaded, so
///   home opens already filled in;
/// - otherwise it goes straight to login / onboarding.
/// Loading is capped by timeouts so a slow network never blocks startup.
class SplashViewBody extends StatefulWidget {
  const SplashViewBody({super.key});

  @override
  State<SplashViewBody> createState() => _SplashViewBodyState();
}

class _SplashViewBodyState extends State<SplashViewBody> {
  static const _dataTimeout = Duration(seconds: 4);
  static const _imagesTimeout = Duration(seconds: 2);

  @override
  void initState() {
    super.initState();
    // Run after the first frame so `context` can be used for precaching.
    WidgetsBinding.instance.addPostFrameCallback((_) => _startup());
  }

  Future<void> _startup() async {
    final onBoardingSeen = Prefs.getBool(kIsOnBoardingSeen) == true;
    final loggedIn = FirebaseAuthService().isLoggedIn();

    if (onBoardingSeen && loggedIn) {
      await _prepareHome();
    }
    if (!mounted) return;

    FlutterNativeSplash.remove();
    if (!onBoardingSeen) {
      Navigator.pushNamed(context, '/on_boarding');
    } else {
      Navigator.pushReplacementNamed(context, loggedIn ? '/home' : '/login');
    }
  }

  /// Loads the home lists into the repository cache and downloads the first
  /// images, so the home screen shows real content immediately.
  Future<void> _prepareHome() async {
    final repo = getIt<ProductRepo>();
    try {
      await Future.wait([
        repo.prefetchHome(),
        getIt<CategoriesCubit>().load(),
      ]).timeout(_dataTimeout);
    } catch (_) {
      return; // Slow/no network: home will show its loading state.
    }
    if (!mounted) return;

    final urls = <String>{};
    for (final load in [
      repo.getOfferProducts(),
      repo.getBestSellingProducts(),
    ]) {
      (await load).fold((_) {}, (List<ProductEntity> products) {
        urls.addAll(
            products.take(6).map((p) => p.imageUrl).whereType<String>());
      });
    }
    if (!mounted) return;

    try {
      await Future.wait(urls.map(
        (url) => precacheImage(NetworkImage(url), context, onError: (_, __) {}),
      )).timeout(_imagesTimeout);
    } catch (_) {
      // Images that aren't ready yet just load on the home screen.
    }
  }

  @override
  Widget build(BuildContext context) {
    // Same logo and size as the native launch screen (180dp wide, centred),
    // so there is no visible jump when the native screen is removed.
    return const Center(
      child: SizedBox(width: 180, child: AppLogo()),
    );
  }
}
