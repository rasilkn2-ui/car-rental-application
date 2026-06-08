import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../view_model/wishlist_view_model.dart';

class WishlistAppBar extends StatelessWidget implements PreferredSizeWidget {
  const WishlistAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: const Color(0xffF5F5F5),
      elevation: 0,
      automaticallyImplyLeading: false,
      title: const Text(
        'Wishlist',
        style: TextStyle(
          fontSize: 30,
          fontWeight: FontWeight.bold,
          color: Color(0xff14213D),
        ),
      ),
      actions: [
        Consumer<WishlistViewModel>(
          builder: (context, vm, child) {
            return Padding(
              padding: const EdgeInsets.only(right: 18),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  const Icon(
                    Icons.favorite,
                    size: 34,
                    color: Color(0xff14213D),
                  ),
                  if (vm.wishlistCars.isNotEmpty)
                    Positioned(
                      right: -8,
                      top: -8,
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: const BoxDecoration(
                          color: Colors.deepOrange,
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          '${vm.wishlistCars.length}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}