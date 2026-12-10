import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruits_app/features/home/presentation/cubits/profile_cubit/profile_cubit.dart';

import '../../../../core/cubits/products_cubit/products_cubit.dart';
import '../../../../core/cubits/profile_photo_cubit/profile_photo_cubit.dart';
import '../../../../core/repos/products_repos/product_repo.dart';
import '../../../../core/services/get_it_services_locator.dart';
import '../../../auth/domain/repos/auth_repo.dart';
import '../cubits/categories_cubit/categories_cubit.dart';
import '../widgets/main_view_body.dart';
import '../widgets/nav_bar/cutsom_botoom_nav_bar.dart';

class MainView extends StatefulWidget {
  const MainView({super.key});

  static const profileTab = 3;

  /// Switches the bottom-nav tab from any widget inside MainView
  /// (e.g. tapping the avatar in the home header opens Profile).
  static void goToTab(BuildContext context, int index) =>
      context.findAncestorStateOfType<_MainViewState>()?._select(index);

  @override
  State<MainView> createState() => _MainViewState();
}

class _MainViewState extends State<MainView> {
  int currentViewIndex = 0;

  @override
  void initState() {
    super.initState();
    // Load the photo of the account that just signed in.
    getIt<ProfilePhotoCubit>().reload();
    // Cached after the splash, so this is free unless the user just logged in.
    getIt<CategoriesCubit>().load();
  }

  void _select(int index) {
    if (index != currentViewIndex) setState(() => currentViewIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: CustomBottomNavBar(
        selectedIndex: currentViewIndex,
        onTapped: _select,
      ),
      body: SafeArea(
        child: MultiBlocProvider(
          providers: [
            BlocProvider(
              create: (context) => ProfileCubit(getIt.get<AuthRepo>()),
            ),
            BlocProvider(
              create: (context) => ProductsCubit(getIt.get<ProductRepo>())
                // Instant hearts from the phone, then one Firestore read
                // to pick up favourites from other devices / a reinstall.
                ..loadCachedFavourites()
                ..syncFavourites(),
            ),
          ],
          child: MainViewBody(currentViewIndex: currentViewIndex),
        ),
      ),
    );
  }
}
