import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:car_rental_application/core/constants/app_colors.dart';

import '../../../../../model/car_model.dart';
import '../../../../../view_model/wishlist_view_model.dart';
import 'package:car_rental_application/view/car/car_details.dart';

class BrandCarCard extends StatelessWidget {
  final CarModel car;

  const BrandCarCard({
    super.key,
    required this.car,
  });

  @override
  Widget build(BuildContext context) {
    final String heroTag = 'brand-car-${car.id}';

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => CarDetailsPage(
              car: car,
              heroTag: heroTag,
            ),
          ),
        );
      },
      child: Container(
        height: 125,
        width: double.infinity,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: [
            SizedBox(
              height: 95,
              width: 125,
              child: Hero(
                tag: heroTag,
                child: Material(
                  color: Colors.transparent,
                  child: Image.network(
                    car.imageUrl,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(
                        Icons.directions_car,
                        size: 50,
                      );
                    },
                  ),
                ),
              ),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          car.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),

                      Consumer<WishlistViewModel>(
                        builder: (context, wishlistProvider, child) {
                          final isWishlisted =
                              wishlistProvider.isInWishlist(car.id);

                          return AnimatedWishlistIcon(
                            isWishlisted: isWishlisted,
                            onTap: () async {
                              await wishlistProvider.toggleWishlist(car);
                            },
                          );
                        },
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  Text(
                    '₹${car.price.toStringAsFixed(0)} / day',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Row(
                    children: [
                      const Icon(Icons.settings, size: 15),

                      const SizedBox(width: 4),

                      Flexible(
                        child: Text(
                          car.transmission,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 14),
                        ),
                      ),

                      const SizedBox(width: 8),

                      Container(
                        height: 14,
                        width: 1,
                        color: Colors.grey.shade300,
                      ),

                      const SizedBox(width: 8),

                      const Icon(
                        Icons.local_gas_station_outlined,
                        size: 15,
                      ),

                      const SizedBox(width: 4),

                      Flexible(
                        child: Text(
                          car.fuel,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 14),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// ❤️ Animated Wishlist Icon
class AnimatedWishlistIcon extends StatefulWidget {
  final bool isWishlisted;
  final VoidCallback? onTap;

  const AnimatedWishlistIcon({
    super.key,
    required this.isWishlisted,
    this.onTap,
  });

  @override
  State<AnimatedWishlistIcon> createState() =>
      _AnimatedWishlistIconState();
}

class _AnimatedWishlistIconState extends State<AnimatedWishlistIcon>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 150),
    );

    _scale = Tween<double>(
      begin: 1,
      end: 1.5,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeOutBack,
      ),
    );
  }

  void _handleTap() {
    widget.onTap?.call();

    _controller.forward(from: 0).then((_) {
      if (mounted) {
        _controller.reverse();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _handleTap,
      child: ScaleTransition(
        scale: _scale,
        child: Icon(
          widget.isWishlisted
              ? Icons.favorite_rounded
              : Icons.favorite_border_rounded,
          size: 24,
          color: widget.isWishlisted
              ? AppColors.primary
              : Colors.grey.shade600,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}