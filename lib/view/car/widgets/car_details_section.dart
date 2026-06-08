import 'package:flutter/material.dart';
import 'package:visibility_detector/visibility_detector.dart';

import '../../../model/car_model.dart';
import 'car_info_card.dart';

class CarDetailsSection extends StatefulWidget {
  final CarModel car;

  const CarDetailsSection({super.key, required this.car});

  @override
  State<CarDetailsSection> createState() => _CarDetailsSectionState();
}

class _CarDetailsSectionState extends State<CarDetailsSection> {
  bool _showAnimation = false;

  void _onVisible(VisibilityInfo info) {
    if (!_showAnimation && info.visibleFraction > 0.25) {
      setState(() {
        _showAnimation = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: const Key('car-details-section'),
      onVisibilityChanged: _onVisible,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Car Details",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: _AnimatedDetailCard(
                  show: _showAnimation,
                  delay: 0,
                  child: CarInfoCard(
                    icon: Icons.event_seat_outlined,
                    title: "Seats",
                    value: widget.car.seats.toString(),
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: _AnimatedDetailCard(
                  show: _showAnimation,
                  delay: 150,
                  child: CarInfoCard(
                    icon: Icons.settings,
                    title: "Transmission",
                    value: widget.car.transmission,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: _AnimatedDetailCard(
                  show: _showAnimation,
                  delay: 300,
                  child: CarInfoCard(
                    icon: Icons.local_gas_station_outlined,
                    title: "Fuel",
                    value: widget.car.fuel,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: _AnimatedDetailCard(
                  show: _showAnimation,
                  delay: 450,
                  child: CarInfoCard(
                    icon: widget.car.isAvailable
                        ? Icons.check_circle_outline
                        : Icons.cancel_outlined,
                    title: "Availability",
                    value: widget.car.isAvailable ? "Available" : "Not Available",
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _AnimatedDetailCard extends StatelessWidget {
  final Widget child;
  final bool show;
  final int delay;

  const _AnimatedDetailCard({
    required this.child,
    required this.show,
    required this.delay,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      opacity: show ? 1 : 0,
      duration: Duration(milliseconds: 8 + delay),
      curve: Curves.easeOut,
      child: AnimatedSlide(
        offset: show ? Offset.zero : const Offset(0, 0.18),
        duration: Duration(milliseconds: 800 + delay),
        curve: Curves.easeOut,
        child: child,
      ),
    );
  }
}