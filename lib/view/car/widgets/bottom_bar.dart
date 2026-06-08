import 'package:car_rental_application/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../model/car_model.dart';
import '../../../model/rental_plan_model.dart';
import '../../date_and_time/date_time_screen.dart';

class BottomBar extends StatelessWidget {
  final CarModel car;
  final RentalPlanModel plan;
  final bool isAvailable;
  final String formattedPrice;

  const BottomBar({
    super.key,
    required this.car,
    required this.plan,
    required this.isAvailable,
    required this.formattedPrice,
  });

  @override
  Widget build(BuildContext context) {
    final double rentCharge = plan.price.toDouble();
    const double feeCharge = 2000;
    final double totalPrice = rentCharge + feeCharge;

    return Container(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(28),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, -6),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              "₹ $formattedPrice ${plan.durationLabel}",
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          SizedBox(
            height: 56,
            width: 150,
            child: ElevatedButton(
              onPressed: isAvailable
                  ? () {
                      final userId =
                          Supabase.instance.client.auth.currentUser?.id;

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => DateTimeScreen(
                            car: car,
                            userId: userId,

                            /// ✅ IMPORTANT FIX
                            /// This sends daily / weekly / monthly
                            /// instead of UI text like "per month"
                            planType: plan.type.name,

                            totalPrice: totalPrice,
                            rentCharge: rentCharge,
                            feeCharge: feeCharge,
                          ),
                        ),
                      );
                    }
                  : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
              child: Text(
                isAvailable ? "Rent Now" : "Unavailable",
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}