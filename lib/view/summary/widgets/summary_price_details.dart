import 'package:flutter/material.dart';

class SummaryPriceDetails extends StatefulWidget {
  final double rentCharge;
  final double feeCharge;
  final double total;

  const SummaryPriceDetails({
    super.key,
    required this.rentCharge,
    required this.feeCharge,
    required this.total,
  });

  @override
  State<SummaryPriceDetails> createState() => _SummaryPriceDetailsState();
}

class _SummaryPriceDetailsState extends State<SummaryPriceDetails> {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF7F4FB),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE6E1EC)),
      ),
      child: Column(
        children: [
          InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: () {
              setState(() {
                isExpanded = !isExpanded;
              });
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
              child: Row(
                children: [
                  const Expanded(
                    child: Text(
                      'Price details',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF1E2746),
                      ),
                    ),
                  ),
                  Icon(
                    isExpanded
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                    color: Colors.black54,
                  ),
                ],
              ),
            ),
          ),
          if (isExpanded) ...[
            const Divider(height: 1),
            _row('Car Rent Charge', widget.rentCharge),
            _row('Fees & Charge', widget.feeCharge),
            const Divider(height: 1),
            _row('Total', widget.total, isBold: true),
          ],
        ],
      ),
    );
  }

  Widget _row(String title, double value, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                fontSize: 15,
                fontWeight: isBold ? FontWeight.w700 : FontWeight.w500,
                color: const Color(0xFF1E2746),
              ),
            ),
          ),
          Text(
            '₹ ${value.toStringAsFixed(0)}',
            style: TextStyle(
              fontSize: 15,
              fontWeight: isBold ? FontWeight.w700 : FontWeight.w500,
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }
}