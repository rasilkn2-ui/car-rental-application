import 'package:flutter/material.dart';
import '../../../model/rental_plan_model.dart';
import 'rental_plan_card.dart';

class RentalPlansSection extends StatelessWidget {
  final List<RentalPlanModel> plans;
  final RentalPlanType selectedType;
  final Function(RentalPlanType) onSelect;

  const RentalPlansSection({
    super.key,
    required this.plans,
    required this.selectedType,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Plans",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 14),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: plans.map((plan) {
              return Padding(
                padding: const EdgeInsets.only(right: 14),
                child: RentalPlanCard(
                  plan: plan,
                  isSelected: selectedType == plan.type,
                  onTap: () => onSelect(plan.type),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}