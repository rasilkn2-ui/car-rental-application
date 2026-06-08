import 'package:flutter/material.dart';

import '../../../../model/brand_model.dart';
import '../../../../model/car_model.dart';
import 'widgets/brand_car_card.dart';
import 'widgets/brand_cars_header.dart';
import 'widgets/brand_info_card.dart';

class BrandCarsScreen extends StatelessWidget {
  final BrandModel brand;
  final CarModel car;

  const BrandCarsScreen({
    super.key,
    required this.brand,
    required this.car,
  });

  String getDisplayName(String name) {
    if (name == 'Mercedes') return 'Benz';
    if (name == 'Land Rover') return 'Defender';
    return name;
  }

  @override
  Widget build(BuildContext context) {
    final brandName = getDisplayName(brand.name);

    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),

              BrandCarsHeader(title: '$brandName Cars'),

              const SizedBox(height: 30),

              TweenAnimationBuilder<double>(
                tween: Tween<double>(begin: 0, end: 1),
                duration: const Duration(milliseconds: 350),
                curve: Curves.easeOut,
                builder: (context, value, child) {
                  return Opacity(
                    opacity: value,
                    child: Transform.translate(
                      offset: Offset(0, 18 * (1 - value)),
                      child: child,
                    ),
                  );
                },
                child: BrandInfoCard(
                  brandName: brandName,
                  logoUrl: brand.logoUrl,
                ),
              ),

              const SizedBox(height: 30),

              const Text(
                'AVAILABLE CAR',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 16),

              BrandCarCard(car: car),
            ],
          ),
        ),
      ),
    );
  }
}