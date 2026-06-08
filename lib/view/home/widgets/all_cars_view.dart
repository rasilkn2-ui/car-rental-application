import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/widgets/car_card.dart';
import '../../../view_model/car_view_model.dart';
import '../../../view_model/cart_view_model.dart';
import '../../../view_model/wishlist_view_model.dart';
import '../../car/car_details.dart';

class AllCarsScreen extends StatelessWidget {
  final String title;
  final bool isPopular;

  const AllCarsScreen({
    super.key,
    required this.title,
    required this.isPopular,
  });

  @override
  Widget build(BuildContext context) {
    final carVm = context.watch<CarViewModel>();
    final wishlistVm = context.watch<WishlistViewModel>();
    final cartVm = context.watch<CartViewModel>();

    final cars = isPopular ? carVm.popularCars : carVm.availableCars;

    return Scaffold(
      backgroundColor: const Color(0xffF8F8F8),
      appBar: AppBar(
        title: Text(title),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: cars.isEmpty
          ? const Center(child: Text('No cars found'))
          : GridView.builder(
              padding: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 14,
              ),
              itemCount: cars.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 1,
                mainAxisSpacing: 18,
                crossAxisSpacing: 10,
                mainAxisExtent: 360,
              ),
              itemBuilder: (context, index) {
                final car = cars[index];

                return CarCard(
                  car: car,
                  heroTag: 'all-${car.id}',
                  isWishlisted: wishlistVm.isInWishlist(car.id),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => CarDetailsPage(
                          car: car,
                          heroTag: 'all-${car.id}',
                        ),
                      ),
                    );
                  },
                  onWishlistTap: () async {
                    await wishlistVm.toggleWishlist(car);
                  },
                  onAddToCartTap: () {
                    cartVm.addToCart(car);

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('${car.name} added to cart'),
                      ),
                    );
                  },
                );
              },
            ),
    );
  }
}