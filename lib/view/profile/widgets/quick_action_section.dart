import 'package:flutter/material.dart';
import 'quick_action_item.dart';

class QuickActionSection extends StatelessWidget {
  final VoidCallback onLicenseTap;
  final VoidCallback onPaymentTap;
  final VoidCallback onContactTap;

  const QuickActionSection({
    super.key,
    required this.onLicenseTap,
    required this.onPaymentTap,
    required this.onContactTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        QuickActionItem(
          icon: Icons.badge_outlined,
          title: 'License',
          onTap: onLicenseTap,
        ),
        QuickActionItem(
          icon: Icons.payment_outlined,
          title: 'Payment',
          onTap: onPaymentTap,
        ),
        QuickActionItem(
          icon: Icons.contact_page_outlined,
          title: 'Contact',
          onTap: onContactTap,
        ),
      ],
    );
  }
}