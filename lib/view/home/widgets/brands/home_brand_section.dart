import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import 'package:car_rental_application/core/widgets/brand_item.dart';
import 'package:car_rental_application/core/widgets/section_title.dart';
import 'package:car_rental_application/model/brand_model.dart';
import 'package:car_rental_application/model/car_model.dart';
import 'package:car_rental_application/view/home/widgets/brands/brand_cars_screen.dart';
import 'package:car_rental_application/view_model/brand_view_model.dart';
import 'package:car_rental_application/view_model/car_view_model.dart';

class HomeBrandSection extends StatefulWidget {
  final BrandViewModel brandProvider;
  final CarViewModel carProvider;

  const HomeBrandSection({
    super.key,
    required this.brandProvider,
    required this.carProvider,
  });

  @override
  State<HomeBrandSection> createState() => _HomeBrandSectionState();
}

class _HomeBrandSectionState extends State<HomeBrandSection> {
  final ScrollController _brandScrollController = ScrollController();
  bool _brandsAtEnd = false;

  @override
  void dispose() {
    _brandScrollController.dispose();
    super.dispose();
  }

  Future<void> _handleBrandSeeAll() async {
    if (!_brandScrollController.hasClients) return;

    await _brandScrollController.animateTo(
      _brandsAtEnd ? 0 : _brandScrollController.position.maxScrollExtent,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );

    if (mounted) {
      setState(() {
        _brandsAtEnd = !_brandsAtEnd;
      });
    }
  }

  void _openBrandDetails(BrandModel brand) {
    final List<CarModel> allCars = [
      ...widget.carProvider.popularCars,
      ...widget.carProvider.availableCars,
    ];

    CarModel? matchedCar;

    try {
      matchedCar = allCars.firstWhere((car) => car.brandId == brand.id);
    } catch (_) {
      matchedCar = null;
    }

    if (matchedCar == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${brand.name} car details not found')),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => BrandCarsScreen(
          car: matchedCar!,
          brand: brand,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final brandProvider = widget.brandProvider;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle(
          title: 'Brands',
          actionText: _brandsAtEnd ? 'See less' : 'See all',
          onTap: _handleBrandSeeAll,
        ),
        const SizedBox(height: 16),
        if (brandProvider.isLoading)
          const _BrandShimmer()
        else if (brandProvider.brands.isEmpty)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 24),
            alignment: Alignment.center,
            child: const Text(
              'No brands found',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
          )
        else
          SizedBox(
            height: 125,
            child: ListView.separated(
              controller: _brandScrollController,
              scrollDirection: Axis.horizontal,
              itemCount: brandProvider.brands.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                final brand = brandProvider.brands[index];

                return BrandItem(
                  brand: brand,
                  onTap: () => _openBrandDetails(brand),
                );
              },
            ),
          ),
      ],
    );
  }
}

class _BrandShimmer extends StatelessWidget {
  const _BrandShimmer();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 125,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: 5,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          return Shimmer.fromColors(
            baseColor: Colors.grey.shade300,
            highlightColor: Colors.grey.shade100,
            child: Container(
              width: 90,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22),
              ),
              child: Column(
                children: [
                  Container(
                    height: 56,
                    width: 56,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    height: 12,
                    width: 60,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}