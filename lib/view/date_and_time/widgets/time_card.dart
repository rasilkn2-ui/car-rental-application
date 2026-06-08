import 'package:car_rental_application/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import '../../../core/constants/app_strings.dart';

class TimeFieldCard extends StatelessWidget {
  final String label;
  final String text;
  final VoidCallback onTap;

  const TimeFieldCard({
    super.key,
    required this.label,
    required this.text,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bool isHint = text == AppStrings.pickTime;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: AppColors.primary,
          ),
        ),
        const SizedBox(height: 12),
        GestureDetector(
          onTap: onTap,
          child: Container(
            height: 52,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: Colors.black87, width: 1.5),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    text,
                    style: TextStyle(
                      fontSize: 16,
                      color: isHint
                          ? Colors.grey.shade500
                          : AppColors.black,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const Icon(
                  Icons.keyboard_arrow_down,
                  size: 28,
                  color:AppColors.primary,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}