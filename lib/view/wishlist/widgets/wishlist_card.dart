import 'package:car_rental_application/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import '../../../model/car_model.dart';

class WishlistCard extends StatelessWidget {
  final CarModel car;
  final VoidCallback onDelete;
  final VoidCallback onAddToCart;

  const WishlistCard({
    super.key,
    required this.car,
    required this.onDelete,
    required this.onAddToCart,
  });

  String get shortInfo {
    final parts = <String>[];

    if (car.transmission.isNotEmpty) parts.add(car.transmission);
    if (car.fuel.isNotEmpty) parts.add(car.fuel);
    if (car.seats > 0) parts.add('${car.seats} Seats');

    return parts.join(' • ');
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 700;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: isMobile ? _mobileLayout() : _webLayout(),
    );
  }

  Widget _mobileLayout() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Align(alignment: Alignment.topRight, child: _deleteButton()),
        const SizedBox(height: 8),
        Center(
          child: Image.network(
            car.imageUrl,
            height: 140,
            fit: BoxFit.contain,
            errorBuilder: (_, __, ___) => const Icon(Icons.car_rental, size: 80),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          car.name,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Color(0xff14213D),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          shortInfo,
          style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
        ),
        const SizedBox(height: 8),
        Text(
          '₹${car.price.toStringAsFixed(0)}',
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Color(0xff14213D),
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(child: _cartButton()),
            const SizedBox(width: 12),
            _ratingSection(),
          ],
        ),
      ],
    );
  }

  Widget _webLayout() {
    return Row(
      children: [
        Expanded(
          flex: 3,
          child: Image.network(
            car.imageUrl,
            height: 220,
            fit: BoxFit.contain,
            errorBuilder: (_, __, ___) => const SizedBox(
              height: 220,
              child: Center(child: Icon(Icons.car_rental, size: 90)),
            ),
          ),
        ),
        const SizedBox(width: 20),
        Expanded(
          flex: 4,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                car.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                shortInfo,
                style: TextStyle(fontSize: 18, color: Colors.grey.shade600),
              ),
              const SizedBox(height: 10),
              Text(
                '₹${car.price.toStringAsFixed(0)}',
                style: const TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary
                ),
              ),
              const SizedBox(height: 22),
              Row(
                children: [
                  Expanded(flex: 3, child: _cartButton()),
                  const SizedBox(width: 24),
                  Expanded(
                    flex: 2,
                    child: Container(
                      padding: const EdgeInsets.only(left: 20),
                      decoration: BoxDecoration(
                        border: Border(
                          left: BorderSide(color: Colors.grey.shade300),
                        ),
                      ),
                      child: _ratingSection(),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(width: 14),
        Align(alignment: Alignment.topCenter, child: _deleteButton()),
      ],
    );
  }

  Widget _deleteButton() {
    return InkWell(
      onTap: onDelete,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        height: 56,
        width: 56,
        decoration: BoxDecoration(
          color: const Color(0xffFDECEC),
          borderRadius: BorderRadius.circular(18),
        ),
        child: const Icon(Icons.delete_outline, color: Colors.red, size: 30),
      ),
    );
  }

  Widget _cartButton() {
    return ElevatedButton.icon(
      onPressed: onAddToCart,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        minimumSize: const Size(double.infinity, 58),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
        elevation: 0,
      ),
      icon: const Icon(Icons.shopping_cart_outlined, size: 24),
      label: const Text(
        'Add to Cart',
        style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
      ),
    );
  }

  Widget _ratingSection() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Icons.star, color: Colors.amber, size: 28),
        const SizedBox(width: 8),
        Text(
          car.rating.toStringAsFixed(1),
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xff14213D),
          ),
        ),
      ],
    );
  }
}