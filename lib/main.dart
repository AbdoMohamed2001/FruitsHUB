import 'package:device_preview/device_preview.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:fruits_app/core/services/get_it_services_locator.dart';
import 'core/cubits/app_settings_cubit/app_settings_cubit.dart';
import 'core/material_routes.dart';
import 'core/services/shared_prefs_services.dart';
import 'core/utils/app_theme.dart';
import 'core/utils/functions/migrate_products_schema.dart';
import 'core/utils/functions/seed_products_from_json.dart';
import 'core/utils/functions/sync_shopee_top_sales.dart';
import 'features/home/presentation/cubits/cart_cubit/cart_cubit.dart';
import 'firebase_options.dart';
import 'generated/l10n.dart';

void main() async {
  final binding = WidgetsFlutterBinding.ensureInitialized();
  // Keep the native launch screen visible until the splash screen has
  // prepared the first screen (see SplashViewBody), so the user sees one
  // logo and then a ready screen.
  FlutterNativeSplash.preserve(widgetsBinding: binding);
  // Draw behind the status/navigation bars so they take the screen colour
  // instead of Android's default grey scrim.
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await Prefs.init();
  setup();
  // TODO: ONE-TIME products seed + migration — remove after it has run once.
  // Runs only until it succeeds once on this device (it used to rewrite all
  // products on every launch, which slowed startup and overwrote edits).
  const seedDoneKey = 'products_seed_done_v1';
  if (kDebugMode &&
      FirebaseAuth.instance.currentUser != null &&
      !Prefs.getBool(seedDoneKey)) {
    () async {
      try {
        await seedProductsFromJson();
        await migrateProductsSchema();
        await Prefs.setBool(seedDoneKey, true);
      } catch (e) {
        debugPrint('products seed/migration failed: $e');
      }
    }();
  }
  // TODO: ONE-TIME Shopee top-sales sync — remove after it has run once.
  const shopeeSyncKey = 'shopee_sales_sync_v2';
  if (kDebugMode &&
      FirebaseAuth.instance.currentUser != null &&
      !Prefs.getBool(shopeeSyncKey)) {
    () async {
      try {
        if (await syncShopeeTopSales()) {
          await Prefs.setBool(shopeeSyncKey, true);
        }
      } catch (e) {
        debugPrint('shopee sales sync failed: $e');
      }
    }();
  }
  runApp(
    DevicePreview(
      enabled: !kReleaseMode,
      builder: (_) => const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<CartCubit>(
          create: (context) => CartCubit(),
        ),
        BlocProvider<AppSettingsCubit>(
          create: (context) => AppSettingsCubit(),
        ),
      ],
      child: BlocBuilder<AppSettingsCubit, AppSettingsState>(
        builder: (context, settings) => MaterialApp(
          localizationsDelegates: [
            S.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: S.delegate.supportedLocales,
          locale: settings.locale,
          themeMode: settings.themeMode,
          debugShowCheckedModeBanner: false,
          title: 'Mawlana',
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          // Switch instantly instead of animating between the two themes;
          // the animation can throw while interpolating text styles.
          themeAnimationDuration: Duration.zero,
          onGenerateRoute: onGenerateRoute,
          // App-wide status bar style that follows the theme.
          builder: (context, child) => AnnotatedRegion<SystemUiOverlayStyle>(
            value: AppTheme.overlayStyleFor(Theme.of(context)),
            child: child!,
          ),
        ),
      ),
    );
  }
}
