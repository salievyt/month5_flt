import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lesson1_5/ui/pages/login_page.dart';
import 'package:lesson1_5/ui/pages/main_page.dart';
import 'package:lesson1_5/ui/pages/detail_page_products.dart';

class AppRouter {
  static final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');

  static final GoRouter router = GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/login',
    routes: [
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: '/products',
        name: 'products',
        builder: (context, state) => const MainPage(),
      ),
      GoRoute(
        path: '/product/:id',
        name: 'productDetail',
        builder: (context, state) {
          final id = int.parse(state.pathParameters['id']!);
          return DetailPageProducts(productId: id);
        },
      ),
    ],
  );
}
