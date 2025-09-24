
import 'package:clot/core/app/injections/injection_container.dart';
import 'package:clot/core/app/recources/styles/app_color.dart';
import 'package:clot/features/auth/domain/repository/auth_repository.dart';
import 'package:clot/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:clot/features/auth/presentation/screens/login_screen.dart';
import 'package:clot/features/auth/presentation/screens/register_screen.dart';
import 'package:clot/features/auth/presentation/screens/splash_screen.dart';
import 'package:clot/firebase_options.dart';
import 'package:clot/navigation_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:overlay_support/overlay_support.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  await EasyLocalization.ensureInitialized();
  await initDependencies();

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('uz'), Locale('ru')],
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) => AuthBloc(sl<AuthRepository>())..add(AuthStarted()),
          ),
        ],
        child: const OverlaySupport.global(child: MyApp()),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final GoRouter router = GoRouter(
      initialLocation: "/splash",
      redirect: (context, state) {
        final user = FirebaseAuth.instance.currentUser;
        final isAuthRoute =
            state.fullPath == "/login" || state.fullPath == "/register";

        if (user == null && !isAuthRoute && state.fullPath != "/splash") {
          return "/login";
        } else if (user != null && isAuthRoute) {
          return "/navigation";
        }
        return null;
      },
      routes: [
        GoRoute(
          path: "/splash",
          builder: (context, state) => const SplashScreen(),
        ),
        GoRoute(
          path: "/login",
          builder: (context, state) => const LoginScreen(),
        ),
        GoRoute(
          path: "/register",
          builder: (context, state) => const RegisterScreen(),
        ),
        GoRoute(
          path: "/navigation",
          builder: (context, state) => const NavigationScreen(),
        ),
      ],
    );

    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp.router(
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            brightness: Brightness.light,
            colorScheme: ColorScheme.fromSeed(seedColor: AppColors.deepPurple),
          ),
          darkTheme: ThemeData(
            brightness: Brightness.dark,
            colorScheme: ColorScheme.fromSeed(
              seedColor: AppColors.deepPurple,
              brightness: Brightness.dark,
            ),
          ),
          localizationsDelegates: context.localizationDelegates,
          supportedLocales: context.supportedLocales,
          locale: context.locale,
          routerConfig: router,
        );
      },
    );
  }
}
