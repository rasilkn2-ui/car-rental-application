import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../model/car_model.dart';
import '../../view_model/wishlist_view_model.dart';

class WishlistButton extends StatelessWidget {
  final CarModel car;

  const WishlistButton({
    super.key,
    required this.car,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<WishlistViewModel>(
      builder: (context, wishlistVm, child) {
        final isFav = wishlistVm.isInWishlist(car.id);

        return InkWell(
          onTap: () async {
            await wishlistVm.toggleWishlist(car);

            if (context.mounted && wishlistVm.error != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(wishlistVm.error!)),
              );
              wishlistVm.clearError();
            }
          },
          borderRadius: BorderRadius.circular(20),
          child: Container(
            height: 34,
            width: 34,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(17),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: Icon(
              isFav ? Icons.favorite : Icons.favorite_border,
              color: isFav ? Colors.red : Colors.grey,
              size: 20,
            ),
          ),
        );
      },
    );
  }
}