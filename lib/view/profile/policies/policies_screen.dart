import 'package:flutter/material.dart';

import 'policy_details_screen.dart';

class PoliciesScreen extends StatelessWidget {
  const PoliciesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final policies = [
      {
        'title': 'Terms & Conditions',
        'content':
            'By using this application, you agree to provide valid information and follow all booking rules. Vehicles must be returned on time and in proper condition. Extra charges may apply for late returns or damages.'
      },
      {
        'title': 'Privacy Policy',
        'content':
            'We value your privacy. Your details such as name, email, phone number and license number are used only for booking and service purposes. We do not share your personal information without permission.'
      },
      {
        'title': 'Cancellation Policy',
        'content':
            'Bookings can be cancelled before the trip start time. Late cancellations may lead to partial charges. Once the rental period has started, cancellation may not be allowed.'
      },
      {
        'title': 'Refund Policy',
        'content':
            'Refunds, when eligible, are processed to the original payment method. Processing time may take 5 to 7 working days. Charges may be deducted based on cancellation timing.'
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            children: [
              Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back_ios_new),
                  ),
                  const SizedBox(width: 4),
                  const Text(
                    'Policies',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Expanded(
                child: ListView.builder(
                  itemCount: policies.length,
                  itemBuilder: (context, index) {
                    final item = policies[index];
                    return Container(
                      margin: const EdgeInsets.only(bottom: 14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: ListTile(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => PolicyDetailScreen(
                                title: item['title']!,
                                content: item['content']!,
                              ),
                            ),
                          );
                        },
                        leading: const Icon(Icons.description_outlined),
                        title: Text(
                          item['title']!,
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        trailing: const Icon(Icons.chevron_right),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}