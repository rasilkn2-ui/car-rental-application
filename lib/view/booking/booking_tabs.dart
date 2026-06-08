import 'package:flutter/material.dart';

class BookingTabs extends StatelessWidget {
  final List<String> tabs;
  final int selectedTab;
  final Function(int) onTap;

  const BookingTabs({
    super.key,
    required this.tabs,
    required this.selectedTab,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(tabs.length, (index) {
        final isSelected = selectedTab == index;

        return GestureDetector(
          onTap: () => onTap(index),
          child: Column(
            children: [
              Text(
                tabs[index],
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: isSelected ? FontWeight.w800 : FontWeight.w500,
                  color: isSelected ? Colors.black : Colors.grey,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                height: 3,
                width: 55,
                decoration: BoxDecoration(
                  color: isSelected
                      ? const Color(0xFF2D3F63)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}