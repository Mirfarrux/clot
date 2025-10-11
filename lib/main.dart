import 'package:clot/core/app/bloc/bloc_scope.dart';
import 'package:clot/core/app/recources/styles/app_color.dart';
import 'package:clot/core/app/routes/app_router.dart';
import 'package:clot/features/address/presentation/bloc/address_bloc.dart';
import 'package:clot/features/checkout/presentation/bloc/checkout_bloc.dart';
import 'package:clot/features/home/presentation/bloc/home_bloc.dart';
import 'package:clot/features/help/presentation/bloc/message_bloc.dart';
import 'package:clot/features/orders/presentation/bloc/order_bloc.dart';
import 'package:clot/features/payment/presentation/bloc/payment_bloc.dart';
import 'package:clot/features/review/presentation/bloc/review_bloc.dart';
import 'package:clot/firebase_options.dart';
import 'package:clot/core/app/injections/injection_container.dart';
import 'package:clot/core/app/bloc/theme_bloc/theme_cubit.dart';
import 'package:clot/core/app/bloc/theme_bloc/theme_state.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:overlay_support/overlay_support.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:clot/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:clot/features/profile/presentation/bloc/profile_bloc.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await EasyLocalization.ensureInitialized();
  await initInjection();

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('uz'), Locale('ru')],
      path: 'assets/translations',
      fallbackLocale: Locale('en'),
      child: BlocScope(
        child: MultiBlocProvider(
          providers: [
            BlocProvider(
              create: (_) => ReviewBloc(
                getReviews: sl(),
                addReview: sl(),
                auth: sl(),
                firestore: sl(),
              ),
            ),
            BlocProvider(create: (_) => AuthBloc(sl())..add(AuthStarted())),
            BlocProvider(
              create: (_) =>
                  ProfileBloc(getUserUsecase: sl(), updateUserUsecase: sl()),
            ),
            BlocProvider(create: (_) => HomeBloc(sl(), sl())),
            BlocProvider(
              create: (_) => MessageBloc(
                sendMessageUseCase: sl(),
                getMessageUsecase: sl(),
              ),
            ),
            BlocProvider(create: (_) => AddressBloc(sl(), sl(), sl(), sl())),
            BlocProvider(
              create: (_) =>
                  PaymentBloc(getCards: sl(), addCard: sl(), removeCard: sl()),
            ),
            BlocProvider(
              create: (_) => OrderBloc(
                addOrderUsecase: sl(),
                deleteOrderUsecase: sl(),
                getUserOrderUsecase: sl(),
                updateOrderQuantityUsecase: sl(),
              ),
            ),
            BlocProvider(
              create: (_) =>
                  CheckoutBloc(placeOrder: sl(), getUserOrders: sl()),
            ),
          ],
          child: const OverlaySupport.global(child: MyApp()),
        ),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(600, 958),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, __) {
        return BlocBuilder<ThemeCubit, ThemeState>(
          builder: (context, state) {
            return MaterialApp.router(
              debugShowCheckedModeBanner: false,
              theme: ThemeData(
                brightness: Brightness.light,
                colorScheme: ColorScheme.fromSeed(
                  seedColor: AppColors.deepPurple,
                ),
              ),
              darkTheme: ThemeData(
                brightness: Brightness.dark,
                colorScheme: ColorScheme.fromSeed(
                  seedColor: AppColors.deepPurple,
                  brightness: Brightness.dark,
                ),
              ),
              themeMode: state.themeMode,
              localizationsDelegates: context.localizationDelegates,
              supportedLocales: context.supportedLocales,
              locale: context.locale,
              routerConfig: appRouter,
            );
          },
        );
      },
    );
  }
}
