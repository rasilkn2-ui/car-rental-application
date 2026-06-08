import 'package:flutter/material.dart';
import 'dot_indicator.dart';

class CarImageSection extends StatelessWidget {
  final String imageUrl;
  final String heroTag; // NEW

  const CarImageSection({
    super.key,
    required this.imageUrl,
    required this.heroTag, // NEW
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 280,
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: const Color(0xffFAFAFA),
            borderRadius: BorderRadius.circular(26),
          ),
          child: Hero( // HERO ADDED
            tag: heroTag,
            child: Image.network(
              imageUrl,
              fit: BoxFit.contain,
            ),
          ),
        ),
        const SizedBox(height: 10),
        const DotIndicator(),
      ],
    );
  }
}