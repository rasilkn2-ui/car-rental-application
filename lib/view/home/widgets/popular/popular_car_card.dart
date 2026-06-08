import 'package:car_rental_application/core/constants/app_colors.dart';
import 'package:car_rental_application/model/car_model.dart';
import 'package:flutter/material.dart';

class PopularCarCard extends StatelessWidget {
  final CarModel car;
  final String heroTag;
  final bool isWishlisted;
  final VoidCallback? onWishlistTap;
  final VoidCallback? onTap;
  final VoidCallback? onAddToCartTap;

  const PopularCarCard({
    super.key,
    required this.car,
    required this.heroTag,
    this.isWishlisted = false,
    this.onWishlistTap,
    this.onTap,
    this.onAddToCartTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          width: 185,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: Colors.grey.shade200),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      car.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary,
                      ),
                    ),
                  ),

                  /// 🔥 Animated Heart
                  AnimatedWishlistIcon(
                    isWishlisted: isWishlisted,
                    onTap: onWishlistTap,
                  ),
                ],
              ),

              const SizedBox(height: 4),

              Text(
                '₹${car.price.toStringAsFixed(0)}',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: Colors.black87,
                ),
              ),

              const SizedBox(height: 8),

              Expanded(
                child: Center(
                  child: Hero(
                    tag: heroTag,
                    child: Image.network(
                      car.imageUrl,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) {
                        return const Icon(
                          Icons.directions_car,
                          size: 70,
                          color: Colors.grey,
                        );
                      },
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 10),

              Row(
                children: [
                  SizedBox(
                    height: 34,
                    child: ElevatedButton(
                      onPressed: onAddToCartTap ??
                          () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('${car.name} added to cart'),
                              ),
                            );
                          },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24),
                        ),
                      ),
                      child: const Text(
                        'Add to Cart',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Icon(Icons.star, color: Colors.amber, size: 18),
                  const SizedBox(width: 3),
                  Text(
                    car.rating.toStringAsFixed(1),
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                      color: AppColors.black,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// ❤️ Same animation used everywhere (consistency)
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

    _scale = Tween<double>(begin: 1, end: 1.5).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeOutBack,
      ),
    );
  }

  void _handleTap() {
    widget.onTap?.call();

    _controller.forward(from: 0).then((_) {
      if (mounted) _controller.reverse();
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _handleTap,
      child: ScaleTransition(
        scale: _scale,
        child: Icon(
          widget.isWishlisted ? Icons.favorite : Icons.favorite_border,
          color: widget.isWishlisted
              ? AppColors.primary   
              : Colors.grey.shade600,
          size: 22,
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