import 'package:car_rental_application/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../model/car_model.dart';
import '../../../view_model/wishlist_view_model.dart';

class CarTopBar extends StatelessWidget {
  final CarModel car;

  const CarTopBar({
    super.key,
    required this.car,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<WishlistViewModel>(
      builder: (context, wishlistVm, _) {
        final isWishlisted = wishlistVm.isInWishlist(car.id);

        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _circle(
              onTap: () => Navigator.pop(context),
              child: const Icon(
                Icons.arrow_back_ios_new,
                size: 22,
                color: Colors.black87,
              ),
            ),
            _circle(
              child: AnimatedTopHeart(
                isWishlisted: isWishlisted,
                onTap: () async {
                  await wishlistVm.toggleWishlist(car);

                  if (context.mounted && wishlistVm.error != null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(wishlistVm.error!)),
                    );
                    wishlistVm.clearError();
                  }
                },
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _circle({
    required Widget child,
    VoidCallback? onTap,
  }) {
    return Container(
      height: 52,
      width: 52,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(26),
      ),
      child: onTap != null
          ? InkWell(
              borderRadius: BorderRadius.circular(26),
              onTap: onTap,
              child: Center(child: child),
            )
          : Center(child: child),
    );
  }
}

class AnimatedTopHeart extends StatefulWidget {
  final bool isWishlisted;
  final VoidCallback onTap;

  const AnimatedTopHeart({
    super.key,
    required this.isWishlisted,
    required this.onTap,
  });

  @override
  State<AnimatedTopHeart> createState() => _AnimatedTopHeartState();
}

class _AnimatedTopHeartState extends State<AnimatedTopHeart>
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

    _scale = Tween<double>(begin: 1.0, end: 1.5).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeOutBack,
      ),
    );
  }

  void _handleTap() {
    widget.onTap();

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