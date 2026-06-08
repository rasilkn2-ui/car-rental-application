import 'package:car_rental_application/view/home/widgets/all_cars_view.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../core/widgets/car_card.dart';
import '../../../../core/widgets/section_title.dart';
import '../../../../view_model/car_view_model.dart';
import '../../../../view_model/cart_view_model.dart';
import '../../../../view_model/wishlist_view_model.dart';
import 'package:car_rental_application/view/car/car_details.dart';

class AvailableCarsSection extends StatelessWidget {
  const AvailableCarsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer3<CarViewModel, WishlistViewModel, CartViewModel>(
      builder: (context, carVm, wishlistVm, cartVm, child) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionTitle(
              title: 'Available Cars',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const AllCarsScreen(
                      title: 'Available Cars',
                      isPopular: false,
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 14),
            if (carVm.isLoading)
              const _AvailableCarsShimmer()
            else if (carVm.errorMessage.isNotEmpty)
              SizedBox(
                height: 100,
                child: Center(
                  child: Text(
                    carVm.errorMessage,
                    style: const TextStyle(color: Colors.red),
                  ),
                ),
              )
            else if (carVm.availableCars.isEmpty)
              const SizedBox(
                height: 100,
                child: Center(
                  child: Text('No available cars found'),
                ),
              )
            else
              SizedBox(
                height: 235,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: carVm.availableCars.length,
                  itemBuilder: (context, index) {
                    final car = carVm.availableCars[index];

                    return Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: CarCard(
                        car: car,
                        heroTag: 'available-${car.id}',
                        isWishlisted: wishlistVm.isInWishlist(car.id),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => CarDetailsPage(
                                car: car,
                                heroTag: 'available-${car.id}',
                              ),
                            ),
                          );
                        },
                        onWishlistTap: () async {
                          await wishlistVm.toggleWishlist(car);

                          if (context.mounted && wishlistVm.error != null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(wishlistVm.error!)),
                            );
                            wishlistVm.clearError();
                          }
                        },
                        onAddToCartTap: () {
                          cartVm.addToCart(car);

                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('${car.name} added to cart'),
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),
              ),
          ],
        );
      },
    );
  }
}

class _AvailableCarsShimmer extends StatelessWidget {
  const _AvailableCarsShimmer();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 235,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 3,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Shimmer.fromColors(
              baseColor: Colors.grey.shade300,
              highlightColor: Colors.grey.shade100,
              child: Container(
                width: 185,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _box(height: 22, width: 110),
                    const SizedBox(height: 10),
                    _box(height: 20, width: 75),
                    const SizedBox(height: 18),
                    Expanded(
                      child: Center(
                        child: _box(height: 85, width: 130),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        _box(height: 34, width: 95, radius: 24),
                        const SizedBox(width: 10),
                        _box(height: 18, width: 45),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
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