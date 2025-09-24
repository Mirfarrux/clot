import 'package:clot/features/auth/presentation/screens/login_screen.dart';
import 'package:clot/features/auth/presentation/screens/register_screen.dart';
import 'package:clot/features/home/presentation/screens/home_screen.dart';
import 'package:clot/features/profile/screen/profile_screen.dart';
import 'package:clot/features/orders/screen/oreder_screen.dart';
import 'package:clot/features/notification/screens/notification_screen.dart';
import 'package:go_router/go_router.dart';

/// AppRouter config
final GoRouter appRouter = GoRouter(
  initialLocation: '/', // dastlabki sahifa
  routes: [
    /// Auth
    GoRoute(
      path: '/login',
      name: 'login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/register',
      name: 'register',
      builder: (context, state) => const RegisterScreen(),
    ),

    /// Home va asosiy sahifalar
    GoRoute(
      path: '/',
      name: 'home',
      builder: (context, state) => const HomeScreen(),
      routes: [

        /// Notification
        GoRoute(
          path: 'notifications',
          name: 'notifications',
          builder: (context, state) => const NotificationScreen(),
        ),

        /// Orders
        GoRoute(
          path: 'orders',
          name: 'orders',
          builder: (context, state) => const OrderScreen(),
        ),

        /// Profile
        GoRoute(
          path: 'profile',
          name: 'profile',
          builder: (context, state) => const ProfileScreen(),
        ),
      ],
    ),
  ],
);
