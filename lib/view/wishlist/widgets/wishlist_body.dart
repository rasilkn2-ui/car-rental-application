import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';

import '../../../view_model/cart_view_model.dart';
import '../../../view_model/wishlist_view_model.dart';
import 'wishlist_card.dart';

class WishlistBody extends StatelessWidget {
  const WishlistBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<WishlistViewModel>(
      builder: (context, vm, child) {
        /// 🔥 SHIMMER LOADING
        if (vm.isLoading) {
          return const _WishlistShimmer();
        }

        /// ERROR
        if (vm.error != null && vm.wishlistCars.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                vm.error!,
                textAlign: TextAlign.center,
              ),
            ),
          );
        }

        /// EMPTY
        if (vm.wishlistCars.isEmpty) {
          return const Center(
            child: Text(
              'Your wishlist is empty',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
          );
        }

        /// DATA
        return ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: vm.wishlistCars.length,
          separatorBuilder: (_, __) => const SizedBox(height: 16),
          itemBuilder: (context, index) {
            final car = vm.wishlistCars[index];

            return WishlistCard(
              car: car,
              onDelete: () async {
                await vm.removeFromWishlist(car.id);

                if (context.mounted && vm.error != null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(vm.error!)),
                  );
                  vm.clearError();
                }
              },
              onAddToCart: () {
                context.read<CartViewModel>().addToCart(car);

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('${car.name} added to cart')),
                );
              },
            );
          },
        );
      },
    );
  }
}

/// 🔥 SHIMMER UI
class _WishlistShimmer extends StatelessWidget {
  const _WishlistShimmer();

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: 4,
      separatorBuilder: (_, __) => const SizedBox(height: 16),
      itemBuilder: (context, index) {
        return Shimmer.fromColors(
          baseColor: Colors.grey.shade300,
          highlightColor: Colors.grey.shade100,
          child: Container(
            height: 120,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Row(
              children: [
                /// IMAGE
                Container(
                  width: 100,
                  height: 80,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),

                const SizedBox(width: 12),

                /// TEXT + BUTTON
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _box(height: 16, width: 120),
                      const SizedBox(height: 8),
                      _box(height: 14, width: 80),
                      const Spacer(),
                      Row(
                        children: [
                          _box(height: 30, width: 90, radius: 20),
                          const SizedBox(width: 8),
                          _box(height: 30, width: 40, radius: 20),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _box({
    required double height,
    required double width,
    double radius = 8,
  }) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}