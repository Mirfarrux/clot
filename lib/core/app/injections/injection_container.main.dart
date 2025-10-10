part of 'injection_container.dart';

final GetIt sl = GetIt.instance;

Future<void> initInjection() async {
  await _initCore();
  await _initFeatures();
}

Future<void> _initCore() async {
  // Shared Preferences
  final prefs = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => prefs);
  sl.registerLazySingleton(() => CacheHelper(prefs));

  // Theme
  sl.registerLazySingleton(() => ThemeCubit());

  // Firebase
  sl.registerLazySingleton(() => FirebaseAuth.instance);
  sl.registerLazySingleton(() => FirebaseFirestore.instance);

  // Dio
  sl.registerLazySingleton<Dio>(() => Dio());
}

Future<void> _initFeatures() async {
  _initAuth();
  _initProfile();
  _initHome();
  _initAddress();
  _initPayment();
  _initHelp();
  _initReview();
  _initOrder();
  _initCheckout();
}

// ================== AUTH ==================
void _initAuth() {
  // Data Source
  sl.registerLazySingleton<AuthDataSource>(() => AuthDataSource(sl()));

  // Repository
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(sl<AuthDataSource>()),
  );

  // Bloc
  sl.registerFactory(() => AuthBloc(sl<AuthRepository>()));
}

// ================== PROFILE ==================
void _initProfile() {
  // Data Source
  sl.registerLazySingleton<ProfileRemoteDataSource>(
    () => ProfileRemoteDataSourceImpl(sl()),
  );

  // Repository
  sl.registerLazySingleton<ProfileRepository>(
    () => ProfileRepositoryImpl(sl<ProfileRemoteDataSource>()),
  );

  // UseCases
  sl.registerLazySingleton(() => GetUserUsecase(sl<ProfileRepository>()));
  sl.registerLazySingleton(() => UpdateUserUsecase(sl<ProfileRepository>()));
}

// ================== HOME ==================
void _initHome() {
  // Data Source
  sl.registerLazySingleton<HomeRemoteSource>(() => HomeRemoteSourceImpl(sl()));

  // Repository
  sl.registerLazySingleton<HomeRepo>(
    () => HomeRepoImpl(sl<HomeRemoteSource>()),
  );

  // UseCases
  sl.registerLazySingleton(() => GetProducts(sl<HomeRepo>()));
  sl.registerLazySingleton(() => GetCategories(sl<HomeRepo>()));

  // Bloc
  sl.registerFactory(() => HomeBloc(sl<GetProducts>(), sl<GetCategories>()));
}

// ================== ADDRESS ==================
void _initAddress() {
  // Data Source
  sl.registerLazySingleton<AddressRemoteDataSource>(
    () => AddressRemoteDataSourceImpl(sl()),
  );

  // Repository
  sl.registerLazySingleton<AddressRepository>(
    () => AddressRepositoryImpl(sl<AddressRemoteDataSource>()),
  );

  // UseCases
  sl.registerLazySingleton(() => AddAddressUsecase(sl<AddressRepository>()));
  sl.registerLazySingleton(() => DeleteAddressUsecase(sl<AddressRepository>()));
  sl.registerLazySingleton(() => GetAddressesUsecase(sl<AddressRepository>()));
  sl.registerLazySingleton(() => UpdateAddressUsecase(sl<AddressRepository>()));

  // Bloc
  sl.registerFactory(() => AddressBloc(sl(), sl(), sl(), sl()));
}

// ================== PAYMENT ==================
void _initPayment() {
  // Repository
  sl.registerLazySingleton<PaymentRepository>(
    () => PaymentRepositoryImpl(
      firestore: sl<FirebaseFirestore>(),
      auth: sl<FirebaseAuth>(),
    ),
  );

  // UseCases
  sl.registerLazySingleton(() => GetCardsUsecase(sl<PaymentRepository>()));
  sl.registerLazySingleton(() => AddCardUsecase(sl<PaymentRepository>()));
  sl.registerLazySingleton(() => RemoveCardUsecase(sl<PaymentRepository>()));

  // Bloc
  sl.registerFactory(
    () => PaymentBloc(getCards: sl(), addCard: sl(), removeCard: sl()),
  );
}

// ================== HELP ==================
void _initHelp() {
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
    () => MessageBloc(sendMessageUseCase: sl(), getMessageUsecase: sl()),
  );
}

// ================== REVIEW ==================
void _initReview() {
  // Data Source
  sl.registerLazySingleton<ReviewRemoteDataSource>(
    () => ReviewRemoteDataSource(sl<FirebaseFirestore>()),
  );

  // Repository
  sl.registerLazySingleton<ReviewRepository>(
    () => ReviewRepositoryImpl(sl<ReviewRemoteDataSource>()),
  );

  // usecases
  sl.registerLazySingleton(() => GetReviewUsecase(sl<ReviewRepository>()));
  sl.registerLazySingleton(() => AddReviewUsecase(sl<ReviewRepository>()));

  // bloc
  sl.registerFactory(
    () => ReviewBloc(
      getReviews: sl<GetReviewUsecase>(),
      addReview: sl<AddReviewUsecase>(),
      auth: sl<FirebaseAuth>(),
      firestore: sl<FirebaseFirestore>(),
    ),
  );
}

// ================== ORDER ==================
void _initOrder() {
  // Data Source
  sl.registerLazySingleton<OrderRemoteDataSource>(
    () => OrderRemoteDataSourceImpl(
      firestore: sl<FirebaseFirestore>(),
      auth: sl<FirebaseAuth>(),
    ),
  );

  // Repository
  sl.registerLazySingleton<OrderRepository>(
    () => OrderRepositoryImpl(sl<OrderRemoteDataSource>()),
  );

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

// ================== CHECKOUT ==================
void _initCheckout() {
  // Data Source
  sl.registerLazySingleton<CheckoutRemoteDataSource>(
    () => CheckoutRemoteDataSourceImpl(firestore: sl()),
  );

  // Repository
  sl.registerLazySingleton<CheckoutRepository>(
    () => CheckoutRepositoryImpl(remoteSource: sl()),
  );

  // Use Cases
  sl.registerLazySingleton(() => PlaceOrder(repository: sl()));
  sl.registerLazySingleton(() => GetUserOrders(repository: sl()));

  // Bloc
  sl.registerFactory<CheckoutBloc>(
    () => CheckoutBloc(placeOrder: sl(), getUserOrders: sl()),
  );
}
