import 'package:car_rental_application/core/widgets/custom_search_bar.dart';
import 'package:flutter/material.dart';

class HomeSearchSection extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String>? onQueryChanged;
  final VoidCallback? onNotificationTap;

  /// 🔥 unread count
  final int unreadCount;

  const HomeSearchSection({
    super.key,
    required this.controller,
    this.onQueryChanged,
    this.onNotificationTap,
    this.unreadCount = 0,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: CustomSearchBar(
            controller: controller,
            onQueryChanged: onQueryChanged,
          ),
        ),

        const SizedBox(width: 12),

        InkWell(
          onTap: onNotificationTap,
          borderRadius: BorderRadius.circular(20),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                height: 62,
                width: 62,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: Colors.grey.shade300,
                  ),
                ),
                child: const Icon(
                  Icons.notifications_none_rounded,
                  size: 28,
                ),
              ),

              /// 🔥 Notification Count Badge
              if (unreadCount > 0)
                Positioned(
                  right: -2,
                  top: -2,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 3,
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 20,
                      minHeight: 20,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Center(
                      child: Text(
                        unreadCount > 99
                            ? '99+'
                            : unreadCount.toString(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}