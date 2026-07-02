import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lesson1_5/core/storage/secure_storage.dart';
import 'package:lesson1_5/di/injection_container.dart';
import 'package:lesson1_5/ui/pages/cart_page.dart';
import 'package:lesson1_5/ui/pages/products_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _checkAuth();
  }

  Future<void> _checkAuth() async {
    final isLoggedIn = await sl<SecureStorage>().isLoggedIn;
    if (mounted && !isLoggedIn) {
      context.go('/login');
    }
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      const ProductsPage(),
      const CartPage(),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: pages,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) => setState(() => _currentIndex = index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.store_outlined),
            selectedIcon: Icon(Icons.store),
            label: 'Магазин',
          ),
          NavigationDestination(
            icon: Icon(Icons.shopping_cart_outlined),
            selectedIcon: Icon(Icons.shopping_cart),
            label: 'Корзина',
          ),
        ],
      ),
    );
  }
}