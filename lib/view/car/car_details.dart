import 'package:flutter/material.dart';
import '../../model/car_model.dart';
import '../../model/rental_plan_model.dart';
import 'widgets/bottom_bar.dart';
import 'widgets/car_details_section.dart';
import 'widgets/car_image_section.dart';
import 'widgets/car_title_section.dart';
import 'widgets/car_top_bar.dart';
import 'widgets/rental_plans_section.dart';

class CarDetailsPage extends StatefulWidget {
  final CarModel car;
  final String heroTag;

  const CarDetailsPage({
    super.key,
    required this.car,
    required this.heroTag,
  });

  @override
  State<CarDetailsPage> createState() => _CarDetailsPageState();
}

class _CarDetailsPageState extends State<CarDetailsPage> {
  RentalPlanType selectedPlanType = RentalPlanType.daily;

  List<RentalPlanModel> get plans {
    final basePrice = widget.car.price.toDouble();

    return [
      RentalPlanModel(
        type: RentalPlanType.daily,
        title: 'Daily Rent',
        subtitle: 'Best for Short Trips',
        price: basePrice,
      ),
      RentalPlanModel(
        type: RentalPlanType.weekly,
        title: 'Weekly Rent',
        subtitle: 'Best for Travel',
        price: basePrice * 6,
      ),
      RentalPlanModel(
        type: RentalPlanType.monthly,
        title: 'Monthly Rent',
        subtitle: 'Best for Work Use',
        price: basePrice * 22,
      ),
    ];
  }

  RentalPlanModel get selectedPlan =>
      plans.firstWhere((e) => e.type == selectedPlanType);

  String formatPrice(double value) {
    return value.toInt().toString().replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'),
      (match) => ',',
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F5F5),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    CarTopBar(car: widget.car),
                    const SizedBox(height: 20),

                    CarImageSection(
                      imageUrl: widget.car.imageUrl,
                      heroTag: widget.heroTag,
                    ),

                    const SizedBox(height: 20),

                    CarTitleSection(car: widget.car),
                    const SizedBox(height: 24),

                    CarDetailsSection(car: widget.car),
                    const SizedBox(height: 24),

                    RentalPlansSection(
                      plans: plans,
                      selectedType: selectedPlanType,
                      onSelect: (type) {
                        setState(() {
                          selectedPlanType = type;
                        });
                      },
                    ),
                  ],
                ),
              ),
            ),

            BottomBar(
              car: widget.car,
              plan: selectedPlan,
              isAvailable: widget.car.isAvailable,
              formattedPrice: formatPrice(selectedPlan.price),
            ),
          ],
        ),
      ),
    );
  }
}