import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'home_screen.dart';
import '../wishlist/wishlist_screen.dart';
import '../cart/cart_screen.dart';
import '../profile/profile_screen.dart';
import '../../view_model/wishlist_view_model.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentIndex = 0;

  final List<Widget> screens = const [
    HomeScreen(),
    WishlistScreen(),
    CartScreen(),
    ProfileScreen(),
  ];

  void onTabTapped(int index) {
    setState(() {
      currentIndex = index;
    });

    if (index == 1) {
      Future.microtask(() {
        context.read<WishlistViewModel>().loadWishlist();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: currentIndex,
        children: screens,
      ),
      bottomNavigationBar: Container(
        height: 65,
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              blurRadius: 10,
              color: Colors.black.withOpacity(0.1),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _navItem(0),
            _navItem(1),
            _navItem(2),
            _navItem(3),
          ],
        ),
      ),
    );
  }

  Widget _navItem(int index) {
    final isSelected = currentIndex == index;

    IconData icon;
    String label;

    switch (index) {
      case 0:
        icon = isSelected ? Icons.home : Icons.home_outlined;
        label = "Home";
        break;
      case 1:
        icon = isSelected ? Icons.favorite : Icons.favorite_border;
        label = "Wishlist";
        break;
      case 2:
        icon = isSelected ? Icons.shopping_cart : Icons.shopping_cart_outlined;
        label = "Cart";
        break;
      case 3:
        icon = isSelected ? Icons.person : Icons.person_outline;
        label = "Profile";
        break;
      default:
        icon = Icons.home;
        label = "Home";
    }

    return GestureDetector(
      onTap: () => onTabTapped(index),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            color: isSelected
                ? Colors.black
                : const Color.fromARGB(255, 157, 157, 157),
            size: 26,
          ),
          if (isSelected) ...[
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          ]
        ],
      ),
    );
  }
}