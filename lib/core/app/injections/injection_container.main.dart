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

  // DIO
  sl.registerLazySingleton<Dio>(() => Dio());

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
  sl.registerLazySingleton<HomeRemoteSource>(() => HomeRemoteSourceImpl(sl()));

  // Repository
  sl.registerLazySingleton<HomeRepo>(() => HomeRepoImpl(sl()));

  // UseCases
  sl.registerLazySingleton(() => GetProducts(sl()));
  sl.registerLazySingleton(() => GetCategories(sl()));
  sl.registerLazySingleton<HomeBloc>(
    () => HomeBloc(sl<GetProducts>(), sl<GetCategories>()),
  );

  // ================== ADDRESS ==================
  // DataSources
  sl.registerLazySingleton<AddressRemoteDataSource>(
    () => AddressRemoteDataSourceImpl(sl()),
  );

  // Repository
  sl.registerLazySingleton<AddressRepository>(
    () => AddressRepositoryImpl(sl()),
  );

  // UseCases
  sl.registerLazySingleton(() => AddAddressUsecase(sl()));
  sl.registerLazySingleton(() => DeleteAddressUsecase(sl()));
  sl.registerLazySingleton(() => GetAddressesUsecase(sl()));
  sl.registerLazySingleton(() => UpdateAddressUsecase(sl()));

  // Bloc
  sl.registerFactory(() => AddressBloc(sl(), sl(), sl(), sl()));

  // ================== PAYMENT ==================
  // Repository
  sl.registerLazySingleton<PaymentRepository>(
    () => PaymentRepositoryImpl(
      firestore: sl<FirebaseFirestore>(),
      auth: sl<FirebaseAuth>(),
    ),
  );

  // Usecases
  sl.registerLazySingleton(() => GetCardsUsecase(sl()));
  sl.registerLazySingleton(() => AddCardUsecase(sl()));
  sl.registerLazySingleton(() => RemoveCardUsecase(sl()));

  // Bloc
  sl.registerFactory(
    () => PaymentBloc(getCards: sl(), addCard: sl(), removeCard: sl()),
  );

  // ================== HELP ==================
  // Data Source
  sl.registerLazySingleton<MessageRemoteDataSource>(
    () => MessageRemoteDataSource(
      firestore: sl<FirebaseFirestore>(),
      auth: sl<FirebaseAuth>(),
      dio: sl<Dio>(),
    ),
  );

  // Repository
  sl.registerLazySingleton<MessageRepository>(
    () => MessageRepositoryImpl(
      remote: sl<MessageRemoteDataSource>(),
      auth: sl<FirebaseAuth>(),
    ),
  );

  // UseCases
  sl.registerLazySingleton(() => SendMessageUseCase(sl<MessageRepository>()));
  sl.registerLazySingleton(() => GetMessageUsecase(sl<MessageRepository>()));

  // Bloc
  sl.registerFactory(
    () => MessageBloc(
      sendMessageUseCase: sl<SendMessageUseCase>(),
      getMessageUsecase: sl<GetMessageUsecase>(),
    ),
  );

// ================== REVIEW ==================
// DataSource
sl.registerLazySingleton<ReviewRemoteSource>(
  () => ReviewRemoteSource(sl<FirebaseFirestore>()),
);

// Repository
sl.registerLazySingleton<ReviewRepository>(
  () => ReviewRepositoryImpl(sl<ReviewRemoteSource>()),
);

// UseCases
sl.registerLazySingleton(() => GetReviews(sl<ReviewRepository>()));
sl.registerLazySingleton(() => AddReview(sl<ReviewRepository>()));

// Bloc
sl.registerFactory(
  () => ReviewBloc(
    sl<GetReviews>(),
    sl<AddReview>(),
  ),
);
}
  // ================== ORDER ==================
  // Data Source
  sl.registerLazySingleton<OrderRemoteDataSource>(
    () => OrderRemoteDataSourceImpl(
      firestore: sl<FirebaseFirestore>(),
      auth: sl<FirebaseAuth>(),
    ),
  );

  // Repository
  sl.registerLazySingleton<OrderRepository>(() => OrderRepositoryImpl(sl()));

  // UseCases
  sl.registerLazySingleton(() => AddOrderUsecase(repository: sl()));
  sl.registerLazySingleton(() => DeleteOrderUsecase(repository: sl()));
  sl.registerLazySingleton(() => GetUserOrderUsecase(repository: sl()));
  sl.registerLazySingleton(() => UpdateOrderQuantityUsecase(repository: sl()));

  // Bloc
  sl.registerFactory(
    () => OrderBloc(
      addOrderUsecase: sl(),
      deleteOrderUsecase: sl(),
      getUserOrderUsecase: sl(),
      updateOrderQuantityUsecase: sl(),
    ),
  );
}

