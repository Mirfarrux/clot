part of 'injection_container.dart';

final GetIt sl = GetIt.instance;

Future<void> initInjection() async {
  await _initCache();
  await _initTheme();
  await _initDependencies();
}

Future<void> _initCache() async {
  final prefs = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => prefs); 
  sl.registerLazySingleton(() => CacheHelper(prefs));
}

Future<void> _initTheme() async {
  sl.registerLazySingleton(() => ThemeCubit());
}

Future<void> _initDependencies() async {
  // Firebase Auth
  sl.registerLazySingleton(() => FirebaseAuth.instance);

  // Firebase Firestore
  sl.registerLazySingleton(() => FirebaseFirestore.instance);

  // ================== AUTH ==================
  // AuthBloc
  sl.registerFactory(() => AuthBloc(sl<AuthRepository>()));

  // AuthDataSource
  sl.registerLazySingleton<AuthDataSource>(() => AuthDataSource(sl()));

  // AuthRepository
  sl.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(sl()));

  // ================== PROFILE ==================
  // DataSources
  sl.registerLazySingleton<ProfileRemoteDataSource>(
    () => ProfileRemoteDataSourceImpl(sl()),
  );

  // Repository
  sl.registerLazySingleton<ProfileRepository>(
    () => ProfileRepositoryImpl(sl()),
  );

  // UseCases
  sl.registerLazySingleton(() => GetUserUsecase(sl()));
  sl.registerLazySingleton(() => UpdateUserUsecase(sl()));

  // ================== HOME ==================
  // DataSources
  sl.registerLazySingleton<ProductRemoteDataSource>(
    () => ProductRemoteDataSourceImpl(sl()),
  );

  // Repository
  sl.registerLazySingleton<ProductRepository>(
    () => ProductRepositoryImpl(sl()),
  );

  // UseCases
  sl.registerLazySingleton(() => GetProducts(sl()));
  sl.registerLazySingleton(() => GetProductsByCategory(sl()));

}
