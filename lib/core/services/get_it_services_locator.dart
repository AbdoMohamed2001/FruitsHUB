import 'package:fruits_app/core/cubits/profile_photo_cubit/profile_photo_cubit.dart';
import 'package:fruits_app/core/repos/products_repos/product_repo.dart';
import 'package:fruits_app/core/repos/products_repos/product_repo_impl.dart';
import 'package:fruits_app/core/services/database_services.dart';
import 'package:fruits_app/core/services/firebase_auth_services.dart';
import 'package:fruits_app/core/services/firebase_firestore_services.dart';
import 'package:fruits_app/features/auth/data/repos/auth_repo_impl.dart';
import 'package:fruits_app/features/auth/domain/repos/auth_repo.dart';
import 'package:fruits_app/features/orders/data/repos/orders_repo_impl.dart';
import 'package:fruits_app/features/orders/domain/repos/orders_repo.dart';
import 'package:fruits_app/features/home/data/repos/categories_repo_impl.dart';
import 'package:fruits_app/features/home/domain/repos/categories_repo.dart';
import 'package:fruits_app/features/home/presentation/cubits/categories_cubit/categories_cubit.dart';
import 'package:fruits_app/features/reviews/data/repos/reviews_repo_impl.dart';
import 'package:fruits_app/features/reviews/domain/repos/reviews_repo.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

void setup() {
  getIt.registerSingleton<FirebaseAuthService>(FirebaseAuthService());
  getIt.registerSingleton<DatabaseServices>(FireStoreServices());
  getIt.registerSingleton<AuthRepo>(AuthRepoImpl(
    firebaseAuthService: getIt<FirebaseAuthService>(),
    databaseServices: getIt<DatabaseServices>(),
  ));
  getIt.registerSingleton<ProductRepo>(ProductRepoImpl(
    databaseServices: getIt<DatabaseServices>(),
  ));
  getIt.registerSingleton<OrdersRepo>(OrdersRepoImpl());
  getIt.registerSingleton<ReviewsRepo>(ReviewsRepoImpl());
  getIt.registerSingleton<CategoriesRepo>(CategoriesRepoImpl());
  // App-wide: chips, Discover and search all read the same list.
  getIt.registerLazySingleton<CategoriesCubit>(
      () => CategoriesCubit(getIt<CategoriesRepo>()));
  // App-wide so every avatar (home header, profile card, personal data)
  // updates together.
  getIt.registerLazySingleton<ProfilePhotoCubit>(() => ProfilePhotoCubit());
}
