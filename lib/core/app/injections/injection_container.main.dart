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

  // ================== Address ==================
  // Data source
  sl.registerLazySingleton<AddressRemoteDataSource>(
    () => AddressRemoteDataSourceImpl(FirebaseFirestore.instance),
  );

  // Repository
  sl.registerLazySingleton<AddressRepository>(
    () => AddressRepositoryImpl(sl()),
  );

  // Usecases
  sl.registerLazySingleton(() => AddAddressUsecase(sl()));
  sl.registerLazySingleton(() => GetAddressesUsecase(sl()));
  sl.registerLazySingleton(() => UpdateAddressUsecase(sl()));
  sl.registerLazySingleton(() => DeleteAddressUsecase(sl()));

  // Bloc
  sl.registerFactory(() => AddressBloc(sl(), sl(), sl(), sl()));

  // ================== Payment ==================
  // Data Source
  sl.registerLazySingleton(() => PaymentDataSource(sl()));

  // Repository
  sl.registerLazySingleton<PaymentRepository>(() => PaymentRepositoryImpl(sl()));
  
  // Bloc
  sl.registerFactory(() => PaymentBloc(sl()));
}
