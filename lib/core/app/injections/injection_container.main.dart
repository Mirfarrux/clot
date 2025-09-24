part of 'injection_container.dart';

final GetIt lc = GetIt.instance;
final sl = GetIt.instance;

Future<void> initInjection() async {
  await _initCache();
  await _initTheme();
}

Future<void> _initCache() async {
  final prefs = await SharedPreferences.getInstance();
  lc.registerLazySingleton(() => CacheHelper(prefs));
}

Future<void> _initTheme() async {
  lc.registerLazySingleton(() => ThemeCubit());
}

Future<void> initDependencies() async {
  // Firebase Auth
  sl.registerLazySingleton(() => FirebaseAuth.instance);

  // Services
  sl.registerLazySingleton<AuthDataSource>(() => AuthDataSource(sl()));

  // Repository
  sl.registerLazySingleton<AuthRepository>(() => AuthRepository(sl()));
}
