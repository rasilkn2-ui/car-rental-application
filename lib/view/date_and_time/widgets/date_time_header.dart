import 'package:flutter/material.dart';

class DateTimeHeader extends StatelessWidget {
  final String title;
  final VoidCallback onBackTap;

  const DateTimeHeader({
    super.key,
    required this.title,
    required this.onBackTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 10),
        Row(
          children: [
            GestureDetector(
              onTap: onBackTap,
              child: const Icon(
                Icons.arrow_back_ios_new,
                size: 22,
                color: Colors.black,
              ),
            ),
            const SizedBox(width: 14),
            Text(
              title,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: Color(0xff111827),
              ),
            ),
          ],
        ),
      ],
    );
  }
}