import 'package:car_rental_application/core/constants/app_colors.dart';
import 'package:car_rental_application/core/constants/app_strings.dart';
import 'package:flutter/material.dart';

import 'package:car_rental_application/view/profile/profile_screen.dart';

class HomeHeaderSection extends StatelessWidget {
  final String userName;

  const HomeHeaderSection({
    super.key,
    required this.userName,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Hi $userName 👋",
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                AppStrings.homeSubtitle,
                style: const TextStyle(
                  fontSize: 14,
                  height: 1.2,
                  color: Colors.black87,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),

        //  CLICKABLE PROFILE ICON
        InkWell(
          borderRadius: BorderRadius.circular(30),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const ProfileScreen(),
              ),
            );
          },
          child: CircleAvatar(
            radius: 26,
            backgroundColor: Colors.amber.shade100,
            child: const Icon(
              Icons.person,
              color: Colors.black,
              size: 28,
            ),
          ),
        ),
      ],
    );
  }
}