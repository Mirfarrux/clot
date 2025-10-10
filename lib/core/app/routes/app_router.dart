import 'package:clot/features/auth/presentation/screens/login_screen.dart';
import 'package:clot/features/auth/presentation/screens/register_screen.dart';
import 'package:clot/features/auth/presentation/screens/splash_screen.dart';
import 'package:clot/features/checkout/presentation/screens/checkout_screen.dart';
import 'package:clot/features/checkout/presentation/screens/order_history_screen.dart';
import 'package:clot/features/home/data/models/category_model.dart';
import 'package:clot/features/home/data/models/product_model.dart';
import 'package:clot/features/home/presentation/screens/category_screen.dart';
import 'package:clot/features/home/presentation/screens/home_screen.dart';
import 'package:clot/features/home/presentation/screens/search_screen.dart';
import 'package:clot/features/notification/screens/notification_screen.dart';
import 'package:clot/features/orders/presentation/screens/order_screen.dart';
import 'package:clot/features/address/presentation/screens/address_screen.dart';
import 'package:clot/features/payment/presentation/screens/add_card_screen.dart';
import 'package:clot/features/help/presentation/screens/help_screen.dart';
import 'package:clot/features/payment/presentation/screens/payment_screen.dart';
import 'package:clot/features/profile/presentation/screens/profile_screen.dart';
import 'package:clot/features/profile/presentation/screens/support_screen.dart';
import 'package:clot/features/profile/presentation/screens/wishlist_screen.dart';
import 'package:clot/features/review/presentation/screens/product_detail_screen.dart';
import 'package:clot/navigation_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

final appRouter = GoRouter(
  navigatorKey: navigatorKey,
  initialLocation: "/",
  routes: [
    GoRoute(path: '/', builder: (context, state) => const SplashScreen()),
    GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
    GoRoute(
      path: '/register',
      builder: (context, state) => const RegisterScreen(),
    ),

    StatefulShellRoute.indexedStack(
      parentNavigatorKey: navigatorKey,
      builder: (context, state, navigationShell) =>
          NavigationScreen(navigationShell: navigationShell),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/home',
              builder: (context, state) => const HomeScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/notification',
              builder: (context, state) => const NotificationScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/orders',
              builder: (context, state) => const OrderScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/profile',
              builder: (context, state) => const ProfileScreen(),
            ),
          ],
        ),
      ],
    ),

    GoRoute(
      path: '/address',
      builder: (context, state) {
        final selectMode =
            state.extra != null && (state.extra as Map)['selectMode'] == true;
        return AddressScreen(selectMode: selectMode);
      },
    ),
    GoRoute(
      path: '/wishlist',
      builder: (context, state) => const WishlistScreen(),
    ),
    GoRoute(
      path: '/payment',
      builder: (context, state) {
        final selectMode =
            state.extra != null && (state.extra as Map)['selectMode'] == true;
        return PaymentScreen(selectMode: selectMode);
      },
    ),
    GoRoute(path: '/cart', builder: (context, state) => const AddCardScreen()),
    GoRoute(path: '/help', builder: (context, state) => const HelpScreen()),
    GoRoute(
      path: '/support',
      builder: (context, state) => const SupportScreen(),
    ),
    GoRoute(path: '/search', builder: (context, state) => const SearchScreen()),
    GoRoute(
      path: '/detail',
      builder: (context, state) {
        final data = state.extra as ProductModel;
        return ProductDetailScreen(product: data);
      },
    ),
    GoRoute(
      path: '/category',
      builder: (context, state) {
        final data = state.extra as CategoryModel;
        return CategoryScreen(category: data);
      },
    ),
    GoRoute(path: '/checkout', builder: (context, state) => CheckoutScreen()),
    GoRoute(
      path: '/history',
      builder: (context, state) => OrderHistoryScreen(),
    ),
  ],
);
